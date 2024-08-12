From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lspce-module: 1.1.0-unstable-2024-07-14 -> 1.1.0-unstable-2024-08-04
Date: Mon, 12 Aug 2024 22:52:28 +0000
Message-ID: <332629.c2285032403@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629#issuecomment-2285032403
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was elaborating an answer, however it would not be satisfactory.

My objection with your PR is, basically, two things:
- with one hand your are hiding a thing (lspce-module is not reachable from top-level);
- with the other hand you are exposing the same thing (lspce-module is a parameter).

---------------------------

The main problem is what you said, the builders are not composable.
Indeed my impression is that it was never cogitated before.

The examples you provided are not convincing, I should say.

-  vim-clap does not allow overriding `maple`.  Indeed vim-clap is equivalent to the current status quo of lspce-module.
-  `emacs.pkgs.rime` is not exactly built inside melpaBuild. It is overriden in the file `melpa-packages.nix`:

```nix
        rime = super.rime.overrideAttrs (old: {
          buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.librime ];
          preBuild = (old.preBuild or "") +
          (if pkgs.stdenv.isDarwin then
            ''
              export MODULE_FILE_SUFFIX=".dylib"
              make lib
              mkdir -p /tmp/build/rime-lib
              cp *.dylib /tmp/build/rime-lib
            ''
          else
          ''
            make lib
            mkdir -p /build/rime-lib
            cp *.so /build/rime-lib
          '');
          postInstall = (old.postInstall or "") +
          (if pkgs.stdenv.isDarwin then
          ''
            install -m444 -t $out/share/emacs/site-lisp/elpa/rime-* /tmp/build/rime-lib/*.dylib
          ''
          else
          ''
            install -m444 -t $out/share/emacs/site-lisp/elpa/rime-* /build/rime-lib/*.so
          '');
        });
```

  How should `rime` be built if it was not accepted by MELPA?

The best I can think in this situation is to inject `lspce-module` as an extra attribute inside melpaBuild. I will upload an extra commit.
