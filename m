From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.extra-cmake-modules: fix for strictDeps
Date: Sun, 26 Jan 2025 09:47:19 +0000
Message-ID: <376831.rc1929706522@nixpkgs.nixlore.dev>
In-Reply-To: <376831.rc1929650671@nixpkgs.nixlore.dev>
References: <376831@nixpkgs.nixlore.dev> <376831.rc1929650671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376831#discussion_r1929706522
X-GitHub-Login: FliegendeWurst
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

It is correct by my understanding: `extra-cmake-modules` in nativeBuildInputs => propagatedBuildInputs are also put in nativeBuildInputs. See #64992

In fact anything you put in propagatedNativeBuildInputs would be ignored.

^ @K900
