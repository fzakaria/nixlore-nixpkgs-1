From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 01:12:09 +0000
Message-ID: <269356.rc1406958278@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.80472e375406@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.80472e375406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406958278
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
> @@ -65,7 +65,7 @@ let
>            inherit (luaPackages) requiredLuaModules;
>          };
>          withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
> -        pkgs = luaPackages;
> +        pkgs = builtins.removeAttrs luaPackages [ "luaPackages" ];

All of these recursive removals are technically breaking changes. Shouldn't `recurseForRelease = false` work instead?
