From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector-contrib: 0.87.0 -> 0.96.0
Date: Wed, 14 Feb 2024 13:33:16 +0000
Message-ID: <281809.rc1489470037@nixpkgs.nixlore.dev>
In-Reply-To: <281809.patch.08b58d78541a@nixpkgs.nixlore.dev>
References: <281809@nixpkgs.nixlore.dev> <281809.patch.08b58d78541a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281809#discussion_r1489470037
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
> @@ -41,16 +42,21 @@ buildGoModule rec {
> [...]
>  
>    ldflags = [
>      "-s"
>      "-w"
>      "-X github.com/open-telemetry/opentelemetry-collector-contrib/internal/version.Version=v${version}"
>    ];
>  
> +  passthru.updateScript = nix-update-script { };

Personally I don't put these in when it's just the basic updater as r-ryantm manages just fine and using `nix-update` myself is pretty easy. I don't see a massive amount of people using the maintainer script to trigger these.

But I don't mind that much
