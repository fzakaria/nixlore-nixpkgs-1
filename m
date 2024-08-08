From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Thu, 08 Aug 2024 13:04:45 +0000
Message-ID: <331315.rc1709455135@nixpkgs.nixlore.dev>
In-Reply-To: <331315.rc1698934885@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev> <331315.rc1698934885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#discussion_r1709455135
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -189,6 +189,19 @@ in {
>        };
>      } ./python-runtime-deps-check-hook.sh) {};
>  
> +  relaxBuildSystemRequiresHook = callPackage ({ makePythonHook, packaging, tomlkit }:
> +    makePythonHook {
> +      name = "relax-build-system-requires-hook";
> +      propagatedBuildInputs = [ packaging tomlkit ];

I feel it is way more safe to use the tool that preserves whitespace and comments
