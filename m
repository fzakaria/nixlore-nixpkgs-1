From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 17:07:43 +0000
Message-ID: <347232.rc1792231748@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792103494@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792103494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792231748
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

Oh, ouch, yeah that's a weird edge case in the linked issue. Unlikely to ever occur with niri, but i agree it's then nicer to just not ever have to think about it and use the more precise syntax for all packages in general, including niri.
