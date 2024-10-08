From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 15:33:25 +0000
Message-ID: <347232.rc1792103494@nixpkgs.nixlore.dev>
In-Reply-To: <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792103494
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -26,10 +29,16 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {
>      owner = "YaLTeR";
>      repo = "niri";
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";

What's the point of this change? Is it documented anywhere that this is "best practice" for nixpkgs? As far as i know, this is always exactly equivalent. It's just a longer way to express the exact same idea. So why do it? At the same time, i know this is common to see in nixpkgs. So, "why do it?" is a genuine question here, it's not meant to imply a pessimistic answer.
