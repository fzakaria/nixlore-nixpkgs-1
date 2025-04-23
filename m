From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Wed, 23 Apr 2025 10:39:55 +0000
Message-ID: <370942.rc2055768267@nixpkgs.nixlore.dev>
In-Reply-To: <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r2055768267
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  cargoHash = "sha256-qj1g8ecwB4VwrsUlSHRhIk8TMogNGgu6XbDVAgmtM98=";
> +  postInstall = ''
> +    mkdir $out/include
> +    cp libstl_thumb.h $out/include
> +    mkdir -p $out/thumbnailers
> +    mkdir -p $out/mime/packages
> +    cp stl-thumb.thumbnailer $out/thumbnailers/stl-thumb.thumbnailer

Shouldn't this be `$out/share/thumbnailers/stl-thumb.thumbnailer`?
