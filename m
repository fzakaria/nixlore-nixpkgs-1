From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avbroot: init at 3.4.0
Date: Wed, 10 Jul 2024 00:42:00 +0000
Message-ID: <325931.rc1671404330@nixpkgs.nixlore.dev>
In-Reply-To: <325931.rc1671232375@nixpkgs.nixlore.dev>
References: <325931@nixpkgs.nixlore.dev> <325931.rc1671232375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325931#discussion_r1671404330
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = with lib; {
> +    description = "Sign (and root) Android A/B OTAs with custom keys while preserving Android Verified Boot";
> +    homepage = "https://github.com/chenxiaolong/avbroot";
> +    changelog = "https://github.com/chenxiaolong/avbroot/blob/${src.rev}/CHANGELOG.md";
> +    license = with licenses; gpl3;

i like this pattern in metadata because it's easier to e.g. add more licenses and adds absolutely no confusion — as `with` often does — since it'll never be more complicated than _at most_ a list. i'd prefer to keep it like this, but i also don't care enough to not have this merged because of this. :)
