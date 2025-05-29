From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scroll-reverser: init at 1.9
Date: Thu, 29 May 2025 00:32:41 +0000
Message-ID: <411857.rc2112966285@nixpkgs.nixlore.dev>
In-Reply-To: <411857.patch.11617fbd2e44@nixpkgs.nixlore.dev>
References: <411857@nixpkgs.nixlore.dev> <411857.patch.11617fbd2e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411857#discussion_r2112966285
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    mkdir -p "$out/Applications"
> +    unzip -d "$out/Applications" $src
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
