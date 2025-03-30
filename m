From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutentr: init at 0.3.3
Date: Sun, 30 Mar 2025 04:34:40 +0000
Message-ID: <394476.rc2020063065@nixpkgs.nixlore.dev>
In-Reply-To: <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev> <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476#discussion_r2020063065
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    install -m 444 -D "${desktopItem}/share/applications/"* \
> +      -t $out/share/applications/
> +
> +    mkdir -p $out/share/icons/hicolor/"512"x"512"/apps
> +    cp ${icon} $out/share/icons/hicolor/"512"x"512"/apps/${pname}.svg
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
