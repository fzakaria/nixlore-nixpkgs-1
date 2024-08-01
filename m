From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nc4nix: 0-unstable-2024-03-01 -> 0-unstable-2024-08-01
Date: Thu, 01 Aug 2024 11:24:44 +0000
Message-ID: <331507.rc1699981951@nixpkgs.nixlore.dev>
In-Reply-To: <331507.rc1699972300@nixpkgs.nixlore.dev>
References: <331507@nixpkgs.nixlore.dev> <331507.rc1699972300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331507#discussion_r1699981951
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
> @@ -1,64 +1,14 @@
> [...]
> -    jq '.' "$MAJOR_FILE".tmp >"$MAJOR_FILE"
> -    # Remove the temporary files
> -    rm "$APPS_PER_VERSION"
> -    rm "$MAJOR_FILE".tmp
> -    rm "$MAJOR_FILE".bak
> -done
> +nc4nix -apps $APPS
> +rm *.log

If the log file isn't there something went wrong and it shouldn't fail silently.
