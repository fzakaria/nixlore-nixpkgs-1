From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: S3: Rename autocreate (a no-op) to verify_bucket_exists
Date: Fri, 18 Apr 2025 09:19:16 +0000
Message-ID: <399629.rc2050399795@nixpkgs.nixlore.dev>
In-Reply-To: <399629.rc2050069480@nixpkgs.nixlore.dev>
References: <399629@nixpkgs.nixlore.dev> <399629.rc2050069480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399629#discussion_r2050399795
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -654,7 +658,7 @@ in
>                The name of the S3 bucket.
>              '';
>            };
> -          autocreate = mkOption {
> +          verify_bucket_exists = mkOption {
>              type = types.bool;

I was thinking about that but wasn't totally convinced to do so as i'm not really sure wheter this actually is a sensible default. I've changed it now. Probably better to have the nextcloud default and forcing people to decide by not setting a default (as it stood) is probably also unnecessary.
