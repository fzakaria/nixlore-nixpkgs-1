From: "Eggflaw" <Eggflaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sun, 14 Apr 2024 10:08:43 +0000
Message-ID: <297426.rc1564606162@nixpkgs.nixlore.dev>
In-Reply-To: <297426.rc1554560120@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.rc1554560120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1564606162
X-GitHub-Login: Eggflaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  # Build fails if this is false
> +  dontUseCmakeConfigure = true;
> +
> +  nativeBuildInputs = [ cmake ]
> +    ++ lib.optional stdenv.isLinux gcc9;

Sorry for the late reply.

When I use GCC version 13.2.0, I get the following error: https://gist.github.com/Eggflaw/d2682964b8733628fa35649af36d046f#file-build-log-L193-L255

I tried to temporarily remove the `Werror` option with substituteInPlace, the previous error pops up as a warning but another error pops up when it reaches to 100%
https://gist.github.com/Eggflaw/920dd55bf83471e7faeef289cbbf1b77#file-build-log2-L257-L272
