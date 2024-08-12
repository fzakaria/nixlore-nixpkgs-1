From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npiet: add tests, cleanup
Date: Mon, 12 Aug 2024 07:12:48 +0000
Message-ID: <333766.rc1713264829@nixpkgs.nixlore.dev>
In-Reply-To: <333766.rc1712745970@nixpkgs.nixlore.dev>
References: <333766@nixpkgs.nixlore.dev> <333766.rc1712745970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333766#discussion_r1713264829
X-GitHub-Login: doronbehar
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

> In my opinion this use of `with lib;` is perfectly fine since the scope is small and there is no confusion where the variables come from. Is it documented anywhere that `with lib;` should not be used for `meta`?

Yea this is slightly debatable, See examples:

- https://github.com/NixOS/nixpkgs/pull/293767
- https://github.com/NixOS/nixpkgs/issues/208242
- https://github.com/NixOS/nixpkgs/issues/292468

Feel free to leave this as is, or if you decide to not change your opinion, cc me and I'll merge it as is.
