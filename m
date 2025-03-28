From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-tibber-exporter: init at 3.10.0
Date: Fri, 28 Mar 2025 09:15:53 +0000
Message-ID: <393912.rc2018206341@nixpkgs.nixlore.dev>
In-Reply-To: <393912.rc2018157758@nixpkgs.nixlore.dev>
References: <393912@nixpkgs.nixlore.dev> <393912.rc2018157758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393912#discussion_r2018206341
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "terjesannum";
> +    repo = "tibber-exporter";
> +    tag = "tibber-exporter-${finalAttrs.version}";
> +    hash = "sha256-0YA5J8PmpV2UCD/zP30lrVCdYMX3HC23/9nPMbjAn9E=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH

Yes, SOURCE_DATE is misleading, similar to BUILD_DATE my proposal is up and would be BUILD_COMMIT_DATE, to communicate what is represents and where it really comes from.

And yes, I'm totally thrilled to see when this solution breaks (autoupdater assumptions, upstream changes, ...).
