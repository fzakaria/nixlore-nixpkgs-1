From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Tue, 20 Feb 2024 09:50:26 +0000
Message-ID: <289934.rc1495530610@nixpkgs.nixlore.dev>
In-Reply-To: <289934.rc1495476364@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.rc1495476364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1495530610
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -0,0 +1,216 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  cfg = config.services.scrutiny;
> +
> +  # Helper function for inserting null values in place of empty strings in conf file.
> +  optionalStr = e: if e != "" then e else null;

Oh nice, I didn't know that. Fixed :+1:
