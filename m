From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc912: init at 9.12.1
Date: Fri, 20 Dec 2024 13:51:18 +0000
Message-ID: <366815.rc1893965223@nixpkgs.nixlore.dev>
In-Reply-To: <366815.patch.cc02d83d42e6@nixpkgs.nixlore.dev>
References: <366815@nixpkgs.nixlore.dev> <366815.patch.cc02d83d42e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366815#discussion_r1893965223
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
> @@ -37,21 +34,28 @@
> [...]
> +        final: prev: {
> +          # See https://gitlab.haskell.org/ghc/ghc/-/commit/7890f2d8526dd90584eaa181ab10bd30d90e6743
> +          directory = final.directory_1_3_9_0;
> +          # Depends on directory
> +          process = final.process_1_6_25_0;
> +          # Disable checks to avoid infinite recursion
> +          file-io = prev.file-io.override (
> +            args: args // { mkDerivation = drv: args.mkDerivation (drv // { doCheck = false; }); }

I have done this manually to avoid threading haskellLib down here, but I'm unsure about it
