From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 24 Sep 2024 22:38:53 +0000
Message-ID: <344300.rc1774172537@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1774172537
X-GitHub-Login: Titaniumtown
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

I may not understand this, but is this the total path? Like for instance:
`upload/image.png`
should be sed'd to:
`/var/lib/immich/photos/image.png`?
so TARGET_LOCATION should be:
`/var/lib/immich/photos`

correct me if im wrong. Or is this relative to `mediaLocation`? I know this is explained but maybe provide an example :p
