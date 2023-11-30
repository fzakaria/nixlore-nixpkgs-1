From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 05:36:31 +0000
Message-ID: <269356.rc1410176571@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1406958278@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1406958278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1410176571
X-GitHub-Login: ghost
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

I believe this is resolved now in e13d9f7a433e4821219abfcaaea66ab26c355b9d
