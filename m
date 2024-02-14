From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector-contrib: 0.87.0 -> 0.96.0
Date: Wed, 14 Feb 2024 13:47:11 +0000
Message-ID: <281809.rc1489490154@nixpkgs.nixlore.dev>
In-Reply-To: <281809.rc1489470037@nixpkgs.nixlore.dev>
References: <281809@nixpkgs.nixlore.dev> <281809.rc1489470037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281809#discussion_r1489490154
X-GitHub-Login: bouk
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

Ah TIL, I didn't know that. I guess it just wasn't creating the PRs automatically because the tests were failing
