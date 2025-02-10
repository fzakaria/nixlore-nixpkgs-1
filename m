From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_17: init at 17.2.1; teleport: Use fetchCargoVendor
Date: Mon, 10 Feb 2025 14:10:26 +0000
Message-ID: <380613.rc1949129434@nixpkgs.nixlore.dev>
In-Reply-To: <380613.patch.ce9995c88d94@nixpkgs.nixlore.dev>
References: <380613@nixpkgs.nixlore.dev> <380613.patch.ce9995c88d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380613#discussion_r1949129434
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
> @@ -165,6 +169,8 @@ let
>        cp -R webassets/. $out
>      '';
>    };
> +
> +  buildGoModule = if (lib.versionAtLeast version "17") then buildGo123Module else buildGo122Module;

We could probably keep `buildGoModule` in `generic.nix` and override with the necessary version in `teleport/default.nix`, as we do for wasm-bindgen. That might play slighlty nicer with overrides, i.e. you could do `teleport.override { buildGoModule = ...}` instead of `teleport.override { /* need to pick the correct attr here */ buildGo123Module = ... }`.
