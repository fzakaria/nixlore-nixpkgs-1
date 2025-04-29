From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Tue, 29 Apr 2025 11:23:18 +0000
Message-ID: <361701.rc2066111408@nixpkgs.nixlore.dev>
In-Reply-To: <361701.rc2063555090@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.rc2063555090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2066111408
X-GitHub-Login: FliegendeWurst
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

Extracting them from the ico sounds good, yes. FWIW I don't know of any software that would need X px icons if Y px icons (Y > X) are available. I see lots of derivations that just install one size (256px for example), and nobody complained so far.
