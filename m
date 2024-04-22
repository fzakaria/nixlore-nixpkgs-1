From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Mon, 22 Apr 2024 19:23:07 +0000
Message-ID: <306048.rc1575257466@nixpkgs.nixlore.dev>
In-Reply-To: <306048.patch.2fb9ca71b099@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev> <306048.patch.2fb9ca71b099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#discussion_r1575257466
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    # Yarn wants a real home directory to write cache, config, etc to
> +    export HOME=$NIX_BUILD_TOP/fake_home
> +
> +    fixup-yarn-lock yarn.lock
> +    yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
> +    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
> +

Trailing whitespace, see CI output
