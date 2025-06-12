From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xnconvert: init at v1.105.0
Date: Thu, 12 Jun 2025 23:25:58 +0000
Message-ID: <416273.rc2143813129@nixpkgs.nixlore.dev>
In-Reply-To: <416273.patch.ecc4bf8acb59@nixpkgs.nixlore.dev>
References: <416273@nixpkgs.nixlore.dev> <416273.patch.ecc4bf8acb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416273#discussion_r2143813129
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnconvert/package.nix b/pkgs/by-name/xn/xnconvert/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    mkdir -p $out/share/applications/
> +    cp ${desktopItem}/share/applications/*.desktop $out/share/applications/
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.xnview.com/en/xnconvert";
> +    description = "XnConvert is a fast, powerful and free cross-platform batch image converter. It allows to automate editing of your photo collections: you can rotate, convert and compress your images, photos and pictures easily, and apply over 80 actions (like resize, crop, color adjustments, filter, ...). All common picture and graphics formats are supported (JPEG, TIFF, PNG, GIF, WebP, PSD, JPEG2000, JPEG-XL, OpenEXR, camera RAW, HEIC, PDF, DNG, CR2). You can save and re-use your presets for another batch image conversion.";

According the pkgs readme, description should be kept small, and you may set a `longDescription`:
```suggestion
    description = "Fast, powerful and free cross-platform batch image converter";
    longDescription = ''
      XnConvert is a fast, powerful and free cross-platform batch image converter.
      It allows to automate editing of your photo collections: you can rotate,
      convert and compress your images, photos and pictures easily, and apply over
      80 actions (like resize, crop, color adjustments, filter, ...).
      All common picture and graphics formats are supported (JPEG, TIFF, PNG, GIF,
      WebP, PSD, JPEG2000, JPEG-XL, OpenEXR, camera RAW, HEIC, PDF, DNG, CR2).
      You can save and re-use your presets for another batch image conversion.
    '';
```
