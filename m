From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: init at 0.0.6
Date: Thu, 19 Dec 2024 20:26:28 +0000
Message-ID: <365464.rc1893097748@nixpkgs.nixlore.dev>
In-Reply-To: <365464.patch.5d580a39ed79@nixpkgs.nixlore.dev>
References: <365464@nixpkgs.nixlore.dev> <365464.patch.5d580a39ed79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365464#discussion_r1893097748
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "TechxArtisanStudio";
> +    repo = "Openterface_QT";
> +    rev = "v${version}";
> +    hash = "sha256-pe7idedtlxGGlNUvXQjIF57m2wW+WlWVM0BYOR+CxBU=";
> +  };
> +  nativeBuildInputs = [

If you include `qt6.qmake` in the nativeBuildInputs, you will automatically pick up the qmake configureHook, so you won't need to configure a buildPhase at all.
