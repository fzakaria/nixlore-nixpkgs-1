From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Tue, 29 Apr 2025 10:42:26 +0000
Message-ID: <361701.rc2066033117@nixpkgs.nixlore.dev>
In-Reply-To: <361701.rc2063555090@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.rc2063555090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2066033117
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      --add-flags "-cp '$cp' Audiveris"
> +
> +    install -D -m0644 app/res/icon-64.png "$out/share/icons/hicolor/64x64/apps/audiveris.png"
> +    for size in 16 24 32 48; do
> +      # set modify/create for reproducible builds
> +      gm convert app/res/icon-64.png -scale $size +set date:create +set date:modify icon.png
> +      install -D -m0644 icon.png "$out/share/icons/hicolor/''${size}x$size/apps/audiveris.png"
> +    done

Not sure either what the typical sizes should be. Will do whatever you think is appropriate.

Another option would be to use the upstream ico file and take all the sizes from there, e.g. like this:
```bash
mapfile -t iconSizes < <(magick identify -format '%wx%h\n' app/res/all-icons-256.ico)
i=0
for iconSize in "''${iconSizes[@]}"; do
  magick convert app/res/all-icons-256.ico"[$((i++))]" +set date:create +set date:modify icon.png
  install -D -m0644 icon.png "$out/share/icons/hicolor/$iconSize/apps/audiveris.png"
done
```
