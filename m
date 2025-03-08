From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adventure-games-studio: init at 3.6.1.23
Date: Sat, 08 Mar 2025 03:24:44 +0000
Message-ID: <303177.rc1985962406@nixpkgs.nixlore.dev>
In-Reply-To: <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev> <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177#discussion_r1985962406
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adventure-games-studio/package.nix b/pkgs/by-name/ad/adventure-games-studio/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/{bin,share}
> +    cp usr/bin/ags $out/bin/ags3
> +    cp -r usr/share $out/share
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
