From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Fri, 09 May 2025 16:31:01 +0000
Message-ID: <405028.rc2082037438@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2082037438
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,136 @@
> [...]
> +    # Copy artisan source
> +    cp -r src/* $out/share/artisan/
> +
> +    # Copy icons
> +    cp $out/share/artisan/artisan.png $out/share/pixmaps/
> +
> +    # Create desktop file
> +    cat > $out/share/applications/artisan.desktop <<EOF

should use makeDesktopItem https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-makeDesktopItem
