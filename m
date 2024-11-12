From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3: 4.23 -> 4.24
Date: Tue, 12 Nov 2024 20:10:31 +0000
Message-ID: <355441.rc1838710664@nixpkgs.nixlore.dev>
In-Reply-To: <355441.rc1838583330@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev> <355441.rc1838583330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441#discussion_r1838710664
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -79,16 +144,21 @@ stdenv.mkDerivation rec {
>  
>    separateDebugInfo = true;
>  
> -  passthru.tests = { inherit (nixosTests) i3wm; };
> -
> +  passthru.tests = {
> +    inherit (nixosTests) i3wm;
> +    updateScript = nix-update-script { };

:facepalm:
