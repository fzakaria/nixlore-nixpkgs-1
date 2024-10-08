From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 20:37:53 +0000
Message-ID: <346463.rc1792474745@nixpkgs.nixlore.dev>
In-Reply-To: <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1792474745
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
> +      magick scribbleres/write_512.png -resize ''${i}x''${i} $out/share/icons/hicolor/''${i}x''${i}/apps/${finalAttrs.pname}.png
> +    done
> +
> +    install -Dm444 scribbleres/linux/Write.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/Write.desktop \
> +        --replace-fail 'Exec=/opt/Write/Write' 'Exec=Write' \
> +        --replace-fail 'Icon=Write144x144' 'Icon=${finalAttrs.pname}'

Nit: A patch might be cleaner again again here but this is okay too.
