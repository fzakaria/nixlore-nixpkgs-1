From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Fri, 09 Aug 2024 13:59:29 +0000
Message-ID: <332183.rc1711525218@nixpkgs.nixlore.dev>
In-Reply-To: <332183.rc1709343748@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.rc1709343748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1711525218
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -119,6 +120,9 @@ let
>      ${builtins.concatStringsSep "\n" (map linkManifestEntry enabledManifests)}
>      ${builtins.concatStringsSep "\n" (lib.mapAttrsToList linkChartEntry cfg.charts)}
>      ${builtins.concatStringsSep "\n" (map linkImageEntry cfg.images)}
> +
> +    mkdir -p $(dirname ${containerdConfigTemplateFile})
> +    ${pkgs.coreutils-full}/bin/ln -sfn ${pkgs.writeText "config.toml.tmpl" cfg.containerdConfigTemplate} ${containerdConfigTemplateFile}

Then I wonder why the rest of the file uses `coreutils-full`. Yes, let's use a single way. But likely it should have been `coreutils` everywhere, unless there was a reason for that. (Which I don't know atm.)
