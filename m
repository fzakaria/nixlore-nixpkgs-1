From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Thu, 05 Jun 2025 15:45:54 +0000
Message-ID: <414001.rc2129161516@nixpkgs.nixlore.dev>
In-Reply-To: <414001.patch.496731bdbe11@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev> <414001.patch.496731bdbe11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#discussion_r2129161516
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gentium-book/package.nix b/pkgs/by-name/ge/gentium-book/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    install -Dm644 *.ttf -t $out/share/fonts/truetype
> +    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/${pname}-${version}
> +    cp -r documentation $out/share/doc/${pname}-${version}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Could you avoid please `with lib;`? Use `lib.` explicitly downwards.
