From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: use outputChecks
Date: Thu, 15 Aug 2024 22:03:38 +0000
Message-ID: <334915.rc1719056430@nixpkgs.nixlore.dev>
In-Reply-To: <334915.patch.8b5518ea2293@nixpkgs.nixlore.dev>
References: <334915@nixpkgs.nixlore.dev> <334915.patch.8b5518ea2293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334915#discussion_r1719056430
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -147,7 +147,12 @@ in {
> [...]
>      '';
>      # check that the above patching actually works
> -    disallowedRequisites = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;
> +    outputChecks = let
> +      disallowedRequisites = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;
> +    in {
> +      out = { inherit disallowedRequisites; };
> +      debug = { inherit disallowedRequisites; };

didn't know we had a "debug" output: is that a generic new thing ?
