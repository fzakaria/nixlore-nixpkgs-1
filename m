From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: fix stable / yabridge builds with binutils 2.44
Date: Wed, 23 Apr 2025 12:04:49 +0000
Message-ID: <401107.rc2055900734@nixpkgs.nixlore.dev>
In-Reply-To: <401107.patch.3c40ba828fba@nixpkgs.nixlore.dev>
References: <401107@nixpkgs.nixlore.dev> <401107.patch.3c40ba828fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401107#discussion_r2055900734
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -65,6 +65,16 @@ let
> [...]
> 
> +  # Needed for wine versions < 10.2 to fix compatibility with binutils 2.44
> +  # https://github.com/NixOS/nixpkgs/issues/399714
> +  # https://bugs.winehq.org/show_bug.cgi?id=57819
> +  # https://gitlab.winehq.org/wine/wine/-/merge_requests/7328
> +  patch-binutils-2_44-fix-wine-older-than-10_2 = pkgs.fetchpatch {
> +    name = "binutils-2.44-fix-wine-older-than-10.2";
> +    url = "https://gitlab.winehq.org/wine/wine/-/merge_requests/7328.patch";

Usually we don't allow referencing PRs directly for patches, since they could change. But this PR is merged so it might be okay.
