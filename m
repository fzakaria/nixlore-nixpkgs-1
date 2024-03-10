From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 10 Mar 2024 21:48:12 +0000
Message-ID: <277814.rc1518990835@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1518962011@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1518962011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1518990835
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D FRequest $out/bin/FRequest
> +    install -D LinuxAppImageDeployment/frequest.desktop $out/share/applications/frequest.desktop
> +    install -D LinuxAppImageDeployment/frequest_icon.png $out/share/icons/hicolor/128x128/apps/frequest_icon.png

@doronbehar , removing the `installPhase` completely results in a successful build, but in an empty `result` dir. I've moved them to `postInstall` to make it more clean.
