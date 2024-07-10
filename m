From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Wed, 10 Jul 2024 12:28:56 +0000
Message-ID: <324822.rc1672176590@nixpkgs.nixlore.dev>
In-Reply-To: <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev> <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#discussion_r1672176590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,94 +1,153 @@
> [...]
> +      logo_output_prefix="$out/share/icons/hicolor"
> +      logo_output_path="$logo_output_prefix/''${icon_size}x''${icon_size}/apps"
> +      mkdir -p "$logo_output_path"
> +      mv "$icon_file" "$logo_output_path/$appname.png"
> +    done
> +
> +    makeWrapper "$out/share/wavebox.io/$appname/$appname" "$exe" \
> +      --prefix LD_LIBRARY_PATH : "$rpath" \

Setting LD_LIBRARY_PATH is highly discouraged especially with many libraries. Can this be reduced to the bare minimum instead of using a shotcun approach?
