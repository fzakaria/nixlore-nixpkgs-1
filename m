From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 19 Aug 2025 18:42:46 +0000
Message-ID: <344300.rc2286047205@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1973486391@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1973486391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r2286047205
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,269 @@
> [...]
> +In summary, the goal is to replace the `upload/` prefix with the new
> +*absolute* media location path `TARGET_LOCATION`.
> +
> +In order to change these file paths in the database dump, we can use
> +the following `sed` command:
> +
> +```console
> +# sed "s#upload/(.*)/#$TARGET_LOCATION/\1/#g" ./immich-fixed-search-path.sql > ./immich-final.sql

For some reason, my installation was using absolute paths like `/usr/src/app/upload/thumbs/...` for some paths, but not all. ~~I had to use `sed -E "s#(^|\s)(/usr/src/app/)?upload/([^\t]+)/#\1/srv/large/photos/immich/\3/#g" ./immich-fixed-search-path.sql > ./immich-final.sql`.~~
