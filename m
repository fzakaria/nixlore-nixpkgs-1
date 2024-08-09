From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.composeExtensions: unify the api to use overlays
Date: Fri, 09 Aug 2024 07:58:46 +0000
Message-ID: <333389.rc1710992529@nixpkgs.nixlore.dev>
In-Reply-To: <333389.patch.7dfbdaaf7cb9@nixpkgs.nixlore.dev>
References: <333389@nixpkgs.nixlore.dev> <333389.patch.7dfbdaaf7cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333389#discussion_r1710992529
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -16,7 +16,7 @@ let
>  
>    py = python3.override {
>      self = py;
> -    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([

example for an identical re-implementation of `composeManyExtensions`

-> ` lib.foldr lib.composeExtensions (self: super: { }) ([ ...])`

Is literally the same as composeManyExtensions (minus the lambda reduction).

  composeManyExtensions = overlays:  lib.foldr (x: y: composeExtensions x y) (final: prev: {}) overlays;
