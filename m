From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: 3.4.2 -> unstable-2025-06-04, add support for Qt
Date: Sun, 08 Jun 2025 22:38:51 +0000
Message-ID: <361809.rc2134844523@nixpkgs.nixlore.dev>
In-Reply-To: <361809.patch.5dc502e01095@nixpkgs.nixlore.dev>
References: <361809@nixpkgs.nixlore.dev> <361809.patch.5dc502e01095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361809#discussion_r2134844523
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12311,6 +12311,14 @@ with pkgs;
> [...]
>  
> +  gimagereader-gtk = callPackage ../by-name/gi/gImageReader/package.nix {
> +    withQt6 = false;
> +  };
> +
> +  gimagereader-qt = qt6Packages.callPackage ../by-name/gi/gImageReader/package.nix {
> +    withQt6 = true;
> +  };

it's a bit odd to have gImageReader then gimagereader-gtk / gimagereader-qt as attribute names. 
gImageReader-gtk / gImageReader-qt would be more consistant. Also `gImageReader-gtk` is the same as `gImageReader` so just ditch it.
