From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow: init at 3.0.0
Date: Tue, 13 May 2025 12:34:48 +0000
Message-ID: <406732.rc2086714859@nixpkgs.nixlore.dev>
In-Reply-To: <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
References: <406732@nixpkgs.nixlore.dev> <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406732#discussion_r2086714859
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +    install -d -m 755 $out/share/icons/hicolor/256x256/apps
> +    install -vD ./build/icon.png $out/share/icons/hicolor/256x256/apps/Arrow.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times.
