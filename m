From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopy: init at 2.0.0
Date: Fri, 04 Jul 2025 14:28:48 +0000
Message-ID: <421614.rc2185503434@nixpkgs.nixlore.dev>
In-Reply-To: <421614.patch.050b2a1f1ba4@nixpkgs.nixlore.dev>
References: <421614@nixpkgs.nixlore.dev> <421614.patch.050b2a1f1ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421614#discussion_r2185503434
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopy/package.nix b/pkgs/by-name/sc/scopy/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -m 444 -D ${appimageContents}/scopy.desktop \
> +      $out/share/applications/scopy.desktop
> +
> +    install -m 444 -D ${appimageContents}/scopy.png \
> +      $out/share/icons/hicolor/512x512/apps/scopy.png
> +  '';
> +
> +  meta = with lib; {

Is this a syntactic decision or performance related? I've had [someone previously state](https://github.com/NixOS/nixpkgs/pull/376902#discussion_r1948164014) that not using `with` speeds up evaluation, however, I am not able to find any performance benchmarks that confirm this to affect performance in a meaningful manner.
