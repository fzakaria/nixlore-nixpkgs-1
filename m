From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Mon, 10 Jun 2024 20:03:46 +0000
Message-ID: <318772.rc1633766349@nixpkgs.nixlore.dev>
In-Reply-To: <318772.rc1633283499@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev> <318772.rc1633283499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#discussion_r1633766349
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=$out"
> +    "-DBUILD_TESTING=OFF"
> +    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
> +    "-DBUILD_QT5=OFF"
> +    "-DBUILD_QT6=OFF"
> +    "-DBUILD_QT${qtMajorVersion}=ON"

That would make the logic a lot more complicated, since the script builds files for both Qt 5 and Qt 6 at the same time by default. Better to just disable both and only enable the one we're building for. 

I took this pattern from [`fcitx5-qt`](https://github.com/NixOS/nixpkgs/blob/47e938c5947f97d6f9286e99d620b10169dfa7f1/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix#L32-L35), so this isn't really unheard of either.
