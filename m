From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn-webview-qt: init at 1.1.2
Date: Thu, 14 Nov 2024 17:04:45 +0000
Message-ID: <283560.rc1842600047@nixpkgs.nixlore.dev>
In-Reply-To: <283560.patch.14dfe7b5335a@nixpkgs.nixlore.dev>
References: <283560@nixpkgs.nixlore.dev> <283560.patch.14dfe7b5335a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283560#discussion_r1842600047
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "v${version}-electron";
> +    hash = "sha256-BNotbb2pL7McBm0SQwcgEvjgS2GId4HVaxWUz/ODs6w=";
> +  };
> +  sourceRoot = "source/openfortivpn-webview-qt";
> +
> +  nativeBuildInputs = [ qt6Packages.wrapQtAppsHook qt6Packages.qmake ];
> +  buildInputs = [ qt6Packages.qtwebengine ];
> +  installPhase = ''

Please add runHook preInstall and postInstall.
