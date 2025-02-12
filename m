From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `--include` flags are errorneously passed to `nix-store`
Date: Wed, 12 Feb 2025 17:02:11 +0000
Message-ID: <381457.c2654334828@nixpkgs.nixlore.dev>
In-Reply-To: <381457@nixpkgs.nixlore.dev>
References: <381457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381457#issuecomment-2654334828
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the documentation of `nix-store --realise` is wrong (here is the output of `nix-store --realise --help`):

```
nix-store --realise(1)                                                                   General Commands Manual                                                                   nix-store --realise(1)

Name
       nix-store --realise - build or fetch store objects
...

Common Options
       Most Nix commands accept the following command-line options:
...
       •  -I / --include ⟨#opt-I⟩ path

          Add an entry to the list of search paths used to resolve lookup paths ⟨@docroot@/language/constructs/lookup-path.md⟩.  This option may be given multiple times.

          Paths added through -I take precedence over the nix-path configuration setting ⟨@docroot@/command-ref/conf-file.md#conf-nix-path⟩ and the  NIX_PATH  environment  variable  ⟨@docroot@/command-
          ref/env-common.md#env-NIX_PATH⟩.
```
