From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Wed, 15 Jan 2025 20:52:12 +0000
Message-ID: <359496.rc1917319629@nixpkgs.nixlore.dev>
In-Reply-To: <359496.patch.bff45e560bcd@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.patch.bff45e560bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1917319629
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -Dm444 NOTONOTOConsole_HS/*.ttf -t $out/share/fonts/truetype/notonoto-hs-console
> +    install -Dm444 NOTONOTO35Console_HS/*.ttf -t $out/share/fonts/truetype/notonoto-hs-35console
> +    runHook postInstall
> +  '';
> +  meta = {
> +    description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
> +    homepage = "https://github.com/yuru7/NOTONOTO";
> +    license = lib.licenses.ofl;

```suggestion
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
```
