From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rollo-x1038: init at 1.8.4
Date: Sun, 13 Jul 2025 16:56:38 +0000
Message-ID: <424852.rc2203465291@nixpkgs.nixlore.dev>
In-Reply-To: <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev> <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852#discussion_r2203465291
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    install -c -m 644 rollo-x1038.ppd $out/share/cups/model
> +  '';
> +  meta = with lib; {
> +    description = "CUPS Linux drivers for the Rollo X1038 thermal label printer";
> +    downloadPage = "https://www.rollo.com/driver-linux/";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ChocolateLoverRaj ];
> +    license = licenses.gpl3;

`licenses.gpl#` (`#` is 2 or 3) are deprecated, use `gpl#Only` or `gpl#Plus` (`-or-later`). Judging by the lack of `or any later version` in license headers, it's `gpl3Only`
