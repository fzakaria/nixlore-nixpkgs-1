From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-handler: init at 0.3.16
Date: Sun, 08 Jun 2025 06:51:49 +0000
Message-ID: <414920.rc2134470774@nixpkgs.nixlore.dev>
In-Reply-To: <414920.patch.80f7a889ec92@nixpkgs.nixlore.dev>
References: <414920@nixpkgs.nixlore.dev> <414920.patch.80f7a889ec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414920#discussion_r2134470774
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp ${src}/share/linux/mpv-handler.desktop $out/share/applications/
> +    cp ${src}/share/linux/mpv-handler-debug.desktop $out/share/applications/
> +    cp ${src}/share/linux/config.toml $out/share/

These are used when using the software, but not when simply running the software.
