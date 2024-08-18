From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beidconnect: init at 2.10
Date: Sun, 18 Aug 2024 20:55:59 +0000
Message-ID: <335607.rc1721054799@nixpkgs.nixlore.dev>
In-Reply-To: <335607.r2244393470@nixpkgs.nixlore.dev>
References: <335607@nixpkgs.nixlore.dev> <335607.r2244393470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335607#discussion_r1721054799
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/beidconnect.nix b/nixos/modules/programs/beidconnect.nix
> @@ -0,0 +1,35 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +{
> +  options.programs.beidconnect.enable = lib.mkEnableOption "beidconnect native messaging host";

I am not sure we want a NixOS module for every individual native messaging host like this. It doesn’t scale very well to have these just to link some paths, and Firefox already has a native mechanism to include these messaging hosts (Chromium may too, I’m just not familiar with those options).

I would be more comfortable merging this with the previous version where it was just the package and considering NixOS integration later.
