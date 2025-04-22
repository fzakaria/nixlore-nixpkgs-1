From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redisinsight: 2.48.0 -> 2.68.0
Date: Tue, 22 Apr 2025 15:12:00 +0000
Message-ID: <399823.rc2054331952@nixpkgs.nixlore.dev>
In-Reply-To: <399823.rc2054324485@nixpkgs.nixlore.dev>
References: <399823@nixpkgs.nixlore.dev> <399823.rc2054324485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399823#discussion_r2054331952
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
> @@ -1,123 +1,129 @@
> [...]
> -    runHook postConfigure
> +  # will run yarnConfigHook manually later
> +  dontYarnInstallDeps = true;
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +      yarnOfflineCache="$baseOfflineCache" yarnConfigHook

Nice catch, fixed
