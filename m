From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] liblzf: init at 3.6
Date: Fri, 28 Feb 2025 15:01:47 +0000
Message-ID: <385666.rc1975559942@nixpkgs.nixlore.dev>
In-Reply-To: <385666.patch.7133f618d560@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev> <385666.patch.7133f618d560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666#discussion_r1975559942
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchurl {
> +    url = "http://dist.schmorp.de/liblzf/liblzf-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-nF3gH3ucyuQMP2GdJqer7JmGwGw20mDBec7dBLiftGo=";
> +  };
> +
> +  doCheck = true;
> +
> +  preCheck = ''

Good point. I've fixed that but I realized I need to patch some files to get a shared library out of the build process. I'll push a new commit soon-ish.
