From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rollo-x1038: init at 1.8.4
Date: Sun, 13 Jul 2025 17:15:30 +0000
Message-ID: <424852.rc2203469701@nixpkgs.nixlore.dev>
In-Reply-To: <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev> <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852#discussion_r2203469701
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "CUPS Linux drivers for the Rollo X1038 thermal label printer";
> +    downloadPage = "https://www.rollo.com/driver-linux/";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ChocolateLoverRaj ];
> +    license = licenses.gpl3;
> +  };

```suggestion
  meta = {
    description = "CUPS Linux drivers for the Rollo X1038 thermal label printer";
    downloadPage = "https://www.rollo.com/driver-linux/";
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ ChocolateLoverRaj ];
    license = lib.licenses.gpl3Only;
  };
```
