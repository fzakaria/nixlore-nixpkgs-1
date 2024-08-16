From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: use outputChecks
Date: Fri, 16 Aug 2024 06:18:12 +0000
Message-ID: <334915.rc1719392163@nixpkgs.nixlore.dev>
In-Reply-To: <334915.rc1719056430@nixpkgs.nixlore.dev>
References: <334915@nixpkgs.nixlore.dev> <334915.rc1719056430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334915#discussion_r1719392163
X-GitHub-Login: Ma27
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

No, `separateDebugInfo = true;` causes this (all the debug symbols are written into this output then).
