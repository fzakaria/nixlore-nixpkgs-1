From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3: 4.23 -> 4.24
Date: Tue, 12 Nov 2024 18:29:40 +0000
Message-ID: <355441.rc1838583330@nixpkgs.nixlore.dev>
In-Reply-To: <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev> <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441#discussion_r1838583330
X-GitHub-Login: JohnRTitor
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

Typo, you mistakenly defined updateScript within the tests attrset.
