From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Mon, 07 Jul 2025 21:09:31 +0000
Message-ID: <413422.rc2191015958@nixpkgs.nixlore.dev>
In-Reply-To: <413422.rc2190683715@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.rc2190683715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2191015958
X-GitHub-Login: 6543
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

well I was thinking about extending `assertions` with the nix-var later in a new pull ... but as IFD is a hard forbidden thing ... I will not do it
