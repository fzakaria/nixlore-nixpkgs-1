From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-tibber-exporter: init at 3.10.0
Date: Fri, 28 Mar 2025 08:43:27 +0000
Message-ID: <393912.rc2018157758@nixpkgs.nixlore.dev>
In-Reply-To: <393912.patch.d9ef5c53e38b@nixpkgs.nixlore.dev>
References: <393912@nixpkgs.nixlore.dev> <393912.patch.d9ef5c53e38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393912#discussion_r2018157758
X-GitHub-Login: drupol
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

Naming this `SOURCE_DATE_EPOCH` is misleading. Can you name it differently ? Something like `BUILD_DATE` ?
