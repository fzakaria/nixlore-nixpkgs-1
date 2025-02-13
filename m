From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wesnoth: fix darwin and LLVM 19 compatibility
Date: Thu, 13 Feb 2025 09:44:11 +0000
Message-ID: <381227.rc1954166365@nixpkgs.nixlore.dev>
In-Reply-To: <381227.rc1953718491@nixpkgs.nixlore.dev>
References: <381227@nixpkgs.nixlore.dev> <381227.rc1953718491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381227#discussion_r1954166365
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
> @@ -1,34 +1,118 @@
> [...]
>      owner = "wesnoth";
>      repo = "wesnoth";
> +    tag = finalAttrs.version;
>      hash = "sha256-Uk8omtXYZaneyBr4TASRtIKEyJLGwfKWu9vRQNVpdVA=";
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  patches = lib.optionals stdenv.cc.isClang [

Fair enough, will do!
