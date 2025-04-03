From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Thu, 03 Apr 2025 19:39:23 +0000
Message-ID: <388067.rc2027628195@nixpkgs.nixlore.dev>
In-Reply-To: <388067.rc2012978462@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.rc2012978462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r2027628195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/paths.diff b/pkgs/servers/nextcloud/packages/apps/paths.diff
> @@ -0,0 +1,40 @@
> [...]
> ++          case "memories.vod.path":
> ++            $config->setSystemValue($key, @go-vod@);
> ++            return;
> ++        }
> ++
> +         // Check if the key is valid
> +         if (!\array_key_exists($key, self::DEFAULTS)) {
> +             throw new \InvalidArgumentException("Invalid system config key: {$key}");

Not sure if that is a good solution as it will return a 500 for every such request.
