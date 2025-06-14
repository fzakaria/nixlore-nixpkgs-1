From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everforest-cursors: init at 3212590527
Date: Sat, 14 Jun 2025 04:32:15 +0000
Message-ID: <413378.rc2146430057@nixpkgs.nixlore.dev>
In-Reply-To: <413378.patch.7b3d110d4046@nixpkgs.nixlore.dev>
References: <413378@nixpkgs.nixlore.dev> <413378.patch.7b3d110d4046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413378#discussion_r2146430057
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/everforest-cursors/package.nix b/pkgs/by-name/ev/everforest-cursors/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons
> +    cp -r ./everforest-cursors* $out/share/icons
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
