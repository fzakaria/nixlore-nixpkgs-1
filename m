From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scx: 1.0.5 -> 1.0.6; build all rust subpackages together
Date: Fri, 22 Nov 2024 14:48:07 +0000
Message-ID: <358154.rc1854028339@nixpkgs.nixlore.dev>
In-Reply-To: <358154.patch.a08c650eb557@nixpkgs.nixlore.dev>
References: <358154@nixpkgs.nixlore.dev> <358154.patch.a08c650eb557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358154#discussion_r1854028339
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
> @@ -1,79 +1,36 @@
> [...]
> +      rev = "refs/tags/v${versionInfo.scx.version}";
> +      inherit (versionInfo.scx) hash;
> +    };
> +
> +    meta = {
> +      homepage = "https://github.com/sched-ext/scx";
> +      license = lib.licenses.gpl2Only;
> +      platforms = lib.platforms.linux;

add `changelog = "https://github.com/sched-ext/scx/releases/tag/v${versionInfo.scx.version}"`
