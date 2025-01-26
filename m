From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.extra-cmake-modules: fix for strictDeps
Date: Sun, 26 Jan 2025 03:30:20 +0000
Message-ID: <376831.rc1929650671@nixpkgs.nixlore.dev>
In-Reply-To: <376831.patch.b7f046b9d415@nixpkgs.nixlore.dev>
References: <376831@nixpkgs.nixlore.dev> <376831.patch.b7f046b9d415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376831#discussion_r1929650671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
> @@ -19,11 +20,22 @@ mkDerivation {
> [...]
> +  ];
> +
> +  buildInputs = [
> +    bash
> +  ];
> +
> +  # note: these will be propagated into the same list extra-cmake-modules is in
>    propagatedBuildInputs = [

I am undecided if this is correct or propagatedNativeBuildInputs
