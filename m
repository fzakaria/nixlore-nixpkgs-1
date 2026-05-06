From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: chrome not detecting it
Date: Wed, 06 May 2026 14:04:25 +0000
Message-ID: <420969.c4388861322@nixpkgs.nixlore.dev>
In-Reply-To: <420969@nixpkgs.nixlore.dev>
References: <420969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420969#issuecomment-4388861322
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is an issue also with normal `chromium`, not just `brave. Tested on NixOS 25.11.

I found this independently when investigating Ubuntu and NixOS falling back to the _basic store_ for passwords.

(CC maintainers @networkexception @emilylange)

This is a problem because:

## Problem: Chromium (and derivative browsers') passwords stored in plain-text on disk

As [documented](https://chromium.googlesource.com/chromium/src/+/1fbcd1d2fcab302f8593393135fe6253a963101f/docs/linux/password_storage.md), the `basic` store puts passwords in obfuscated plain-text on disk.

**Anybody who can steal the hard drive can trivially get the passwords**, even when users use `services.gnome.gnome-keyring.enable = true;`. I think this is a security problem because users _think_ that their keyring safe password storage password is used when it isn't.

I wrote a script that outputs all plaintext passwords:

https://gist.github.com/nh2/3ddb2db465ec6066a860d10a042dabde

## Workaround
```nix
  # Wrapped Chromium to expose libsecret
  wrappedChromium = pkgs.symlinkJoin {
    name = "chromium-libsecret-fix";
    paths = [ pkgs.chromium ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      # Wrap the binary to expose libsecret to dlopen
      wrapProgram $out/bin/chromium \
        --prefix LD_LIBRARY_PATH : "${pkgs.libsecret}/lib"
      wrapProgram $out/bin/chromium-browser \
        --prefix LD_LIBRARY_PATH : "${pkgs.libsecret}/lib"
    '';
  };
```
## Proper fix

I suspect a proper fix will be to insert
```nix
        # When Chromium cannot find a secret store, it falls back to storing
        # the passwords in obfuscated plain text, see:
        #     https://chromium.googlesource.com/chromium/src/+/1fbcd1d2fcab302f8593393135fe6253a963101f/docs/linux/password_storage.md
        libsecret
```
into `libPath` here:

https://github.com/NixOS/nixpkgs/blob/c9d1572336ba8ba2936add51ea4615a6bc1effaa/pkgs/applications/networking/browsers/chromium/default.nix#L148-L155

I suspect this will cause a full chromium rebulid.

That is unfortunate; it would be better if the main chromium derivation was separate from the build of its wrapper scripts.

## Migration problem

When Chromium uses a different password storage backend than it did before, it **does not migrate** existing passwords.

The ones that the user stored so far simply disappear.

Users must manually migrate them using the `Import passwords`/`Export passwords` feature at [chrome://password-manager/settings](chrome://password-manager/settings):

https://github.com/user-attachments/assets/e73ef701-a698-40f3-9cb1-780c9b25ec2a

So we might want to make this fix only for a full NixOS release, and put it as a breaking change into the release notes.

Or we write a wrapper script that migrates it for the user, using the fact that all the passwords are plain-text, similar to how my extraction script above does it, inserting them for Chromium somehow if possible.

I haven't confirmed it yet, but strongly suspect that the old plain text passwords will not be deleted by Chromium when switching the store; they will still be on disk, and available when launching with `chromium --password-store=basic`.

* This is good for users getting their passwords back after we migrate them.
* But it also means users need to explicitly delete them if they don't want them plain-text on disk.

## For detail investigation

The plain-text store is in: `$HOME/.config/chromium/Default/'Login Data'`

You can launch `chromium` with the `'--vmodule=*libsecret*=1,*key_storage*=1'` flags. It will output e.g.:
```
[...:ERROR:components/os_crypt/async/browser/freedesktop_secret_key_provider.cc:292] Unknown password store: gnome
[...:VERBOSE1:components/os_crypt/sync/key_storage_util_linux.cc:46] Password storage detected desktop environment: XFCE
[...:VERBOSE1:components/os_crypt/sync/key_storage_linux.cc:116] Selected backend for OSCrypt: GNOME_LIBSECRET
[...:VERBOSE1:components/os_crypt/sync/libsecret_util_linux.cc:196] Could not load libsecret-1.so.0: libsecret-1.so.0: cannot open shared object file: No such file or directory
[...:WARNING:components/os_crypt/sync/key_storage_linux.cc:166] OSCrypt tried Libsecret but couldn't initialise.
[...:VERBOSE1:components/os_crypt/sync/key_storage_linux.cc:135] OSCrypt did not initialize a backend.
```
In there, the `libsecret-1.so.0: cannot open shared object file: No such file or directory` is the problem.

Once fixed, it should output e.g.:
```
[...:VERBOSE1:components/os_crypt/sync/key_storage_util_linux.cc:46] Password storage detected desktop environment: XFCE
[...:VERBOSE1:components/os_crypt/sync/key_storage_linux.cc:116] Selected backend for OSCrypt: GNOME_LIBSECRET
[...:VERBOSE1:components/os_crypt/sync/key_storage_linux.cc:163] OSCrypt using Libsecret as backend.
[...:VERBOSE1:components/os_crypt/sync/key_storage_libsecret.cc:53] Libsecret key created: 2025-12-11 15:29:35.000000 UTC
[...:VERBOSE1:components/os_crypt/sync/key_storage_libsecret.cc:54] Libsecret key last modified: 2025-12-11 15:29:35.000000 UTC
```
Existing Chromium `libsecret ` connections can be shown like this:
```sh
nix-shell -p libsecret --run 'secret-tool search application chromium'
```
