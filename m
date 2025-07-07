From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Mon, 07 Jul 2025 20:18:19 +0000
Message-ID: <413422.rc2190944229@nixpkgs.nixlore.dev>
In-Reply-To: <413422.rc2190683715@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.rc2190683715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2190944229
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -55,6 +55,10 @@ let
>      };
>    };
>  
> +  # Load the shipped.json from the Nextcloud package to get alwaysEnabled apps
> +  shippedJson = builtins.fromJSON (builtins.readFile "${overridePackage}/core/shipped.json");

actually you don't need mandatoryApps to be a nix variable. it could be computed with bash or python inside the script where you use mandatoryApps. This way, the json is only used at build time, not at evaluation time.
