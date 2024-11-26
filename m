From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopToDarwinBundle: fix 16x, 32x app icons
Date: Tue, 26 Nov 2024 18:03:31 +0000
Message-ID: <358247.rc1859023666@nixpkgs.nixlore.dev>
In-Reply-To: <358247.patch.3b52cd4c1bde@nixpkgs.nixlore.dev>
References: <358247@nixpkgs.nixlore.dev> <358247.patch.3b52cd4c1bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358247#discussion_r1859023666
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -107,11 +108,27 @@ convertIconTheme() {
> [...]
> +            convertIfUnsupportedIcon "$out" "$iconSize" "$scale"
>          else
>              return 1
>          fi
>      }
>  
> +    # macOS does not correctly display 16x and 32x png icons on app bundles
> +    # they need to be converted to rgb+mask (argb is supported only from macOS 11)

We’re about to switch unstable to require macOS ≥ 11.3; what would need changing here to use ARGB? (We can keep it like this in the current PR for backport to 24.11).
