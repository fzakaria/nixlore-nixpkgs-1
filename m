From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npiet: add tests, cleanup
Date: Sun, 11 Aug 2024 16:14:48 +0000
Message-ID: <333766.rc1713015288@nixpkgs.nixlore.dev>
In-Reply-To: <333766.rc1712745970@nixpkgs.nixlore.dev>
References: <333766@nixpkgs.nixlore.dev> <333766.rc1712745970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333766#discussion_r1713015288
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npiet/package.nix b/pkgs/by-name/np/npiet/package.nix
> @@ -40,6 +47,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.bertnase.de/npiet/";
>      license = licenses.gpl2Only;
>      platforms = platforms.unix;
> +    mainProgram = "npiet";
>      maintainers = with maintainers; [ Luflosi ];

In my opinion this use of `with lib;` is perfectly fine since the scope is small and there is no confusion where the variables come from.
Is it documented anywhere that `with lib;` should not be used for `meta`?
