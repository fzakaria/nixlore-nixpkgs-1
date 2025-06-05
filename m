From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traccar: Rework configuration file creation.
Date: Thu, 05 Jun 2025 17:11:23 +0000
Message-ID: <413653.rc2129399351@nixpkgs.nixlore.dev>
In-Reply-To: <413653.rc2127438195@nixpkgs.nixlore.dev>
References: <413653@nixpkgs.nixlore.dev> <413653.rc2127438195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413653#discussion_r2129399351
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
> @@ -65,7 +83,7 @@ in
>  
>    config =
>      let
> -      configuration = mkConfig cfg.settings;
> +      configuration = if cfg.settingsPath != null then cfg.settingsPath else mkConfig cfg.settings;

And does the `settingsFile` override work? The condition here checks for "settingsPath" which is not defined in this file.
