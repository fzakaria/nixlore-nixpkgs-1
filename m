From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Wed, 25 Sep 2024 06:07:44 +0000
Message-ID: <344300.rc1774556421@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1774172537@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1774172537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1774556421
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,265 @@
> [...]
> +[Immich "Files Custom Locations" documentation](https://immich.app/docs/guides/custom-locations/)
> +for more information.
> +
> +In order to fix these file paths in our database dump, we can use the
> +following `sed` command:
> +
> +```console
> +# sed "s#upload/(.*)/#$TARGET_LOCATION/\1/#g" ./immich.sql > ./immich-new-path.sql

It seems that Immich stores paths based on the value of `IMMICH_MEDIA_LOCATION`. For Docker deployments that value was `./upload`, and for NixOS it's going to be `$TARGET_LOCATION`

So we want to replace the relative `upload/` path with an absolute `$TARGET_LOCATION`.
