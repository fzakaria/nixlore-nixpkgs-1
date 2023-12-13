From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dialect: 2.1.1 -> 2.2.0
Date: Wed, 13 Dec 2023 01:51:16 +0000
Message-ID: <273475.c1853142293@nixpkgs.nixlore.dev>
In-Reply-To: <273475@nixpkgs.nixlore.dev>
References: <273475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273475#issuecomment-1853142293
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs. Translation fails with the following error for me:
```
ERROR:root:Response has failed: TLS support is not available
```

On the other hand, the version in `master` and `nixos-unstable` doesn't even run at all on either of the two NixOS systems I tried:
```
$ nix run nixpkgs#dialect

(dialect:126985): dconf-WARNING **: 02:48:43.242: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(dialect:126985): dconf-WARNING **: 02:48:43.242: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
Traceback (most recent call last):
  File "/nix/store/y9rpsdpqay7w6j3g5bi5sfqk1j4kw6zn-dialect-2.1.1/share/dialect/dialect/main.py", line 54, in do_activate
    self.window = DialectWindow(
                  ^^^^^^^^^^^^^^
  File "/nix/store/y9rpsdpqay7w6j3g5bi5sfqk1j4kw6zn-dialect-2.1.1/share/dialect/dialect/window.py", line 129, in __init__
    self.setup()
  File "/nix/store/y9rpsdpqay7w6j3g5bi5sfqk1j4kw6zn-dialect-2.1.1/share/dialect/dialect/window.py", line 150, in setup
    self.load_translator(True)
  File "/nix/store/y9rpsdpqay7w6j3g5bi5sfqk1j4kw6zn-dialect-2.1.1/share/dialect/dialect/window.py", line 281, in load_translator
    on_loaded(True)  # Assume successful loading.
    ^^^^^^^^^^^^^^^
  File "/nix/store/y9rpsdpqay7w6j3g5bi5sfqk1j4kw6zn-dialect-2.1.1/share/dialect/dialect/window.py", line 251, in on_loaded
    self.dest_lang_selector.set_selected(self.dest_langs[0], notify=False)
                                         ~~~~~~~~~~~~~~~^^^
IndexError: list index out of range
```

Haven't tried installing GNOME and running under GNOME though, maybe that's important.
