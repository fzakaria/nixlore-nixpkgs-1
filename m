From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 12:28:52 +0000
Message-ID: <350383.c2435161361@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2435161361
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were so kind to try to help you and provided a fix for your problem and even a better approach you fail to acknowledge.
Your reaction:
> This lines is incorrect:
and
> I did the rebuild after deleting and saving this line, then I tried to run ente-auth appimage again, it didn't work. I got the same error.

Without the fix, no wonder.

Please inform yourself better and refrain from jumping to conclusions.

Clearly you didn't read your reference:
https://wiki.nixos.org/w/index.php?title=Appimage#Register_AppImage_files_as_a_binary_type_to_binfmt_misc
Else you could have tried to run the AppImage directly:
```shell
chmod +x ente-auth-v4.0.2-x86_64.AppImage
./ente-auth-v4.0.2-x86_64.AppImage
```which would have used the `configuration.nix` configured and fixed `appimage-run`.

Instead each time you ran the `nix-env` or `nix-shell` installed ones which are not affected by the proposed fix. Which you could have guessed or asked about.

The following is a working configuration (possibly minus a `;` you should be able to add without making a fuss about it)
```nix
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      # Extra libraries and packages for Appimage run
      extraPkgs = pkgs:
        with pkgs; [
          libepoxy
          brotli
          xdg-user-dirs
        ];
    };
  };
```If it doesn't work, this would implicate your configuration or usage of it.

An alternative with `nix-shell`:
```bash
nix-shell -p '(import <nixpkgs> {}).appimage-run.override { extraPkgs = p: [ p.libepoxy p.brotli p.xdg-user-dirs ]; }' --run "appimage-run ente-auth-v4.0.2-x86_64.AppImage"
```
You wrote bug reports about this on three projects and created a lot of noise.
This costs time and energy of the community which is limited and should not be carelessly abused.
