From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: unpin go1.20
Date: Wed, 14 Feb 2024 17:47:09 +0000
Message-ID: <288799.rc1489854474@nixpkgs.nixlore.dev>
In-Reply-To: <288799.rc1489709061@nixpkgs.nixlore.dev>
References: <288799@nixpkgs.nixlore.dev> <288799.rc1489709061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288799#discussion_r1489854474
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -15,7 +15,7 @@ let
>      hash = "sha256-OQo21RHk0c+eARKrA2qB4NAWWanb94DOZm4b9lqDz8o=";
>    };
>  in
> -buildGo120Module {
> +buildGoModule {

- They are actually using Go 1.21 in the build step, it will fit for current `buildGoModule` than now. https://github.com/suzuki-shunsuke/pinact/blob/84d8bc0489a5bc286b4442b7990adc8d2e9d4a54/.github/workflows/release.yaml#L12
- I have tested the actual behavior with `nix run github:aaronjheng/nixpkgs/86025874d5c303d1c024ef4a61477e360cff84f8#pinact -- run`
