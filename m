From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Mon, 07 Jul 2025 18:53:16 +0000
Message-ID: <413422.rc2190820422@nixpkgs.nixlore.dev>
In-Reply-To: <413422.rc2190683715@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.rc2190683715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2190820422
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

> this looks like IFD

not sure but it should not as `overridePackage` hast to be evaluated and build anyway ...

what i for sure can say: this does not trigger any more builds as it already has :D
