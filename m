From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sat, 24 Aug 2024 09:29:20 +0000
Message-ID: <264126.rc1729869430@nixpkgs.nixlore.dev>
In-Reply-To: <264126.patch.dfd8a367d7e6@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev> <264126.patch.dfd8a367d7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#discussion_r1729869430
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -129,7 +148,8 @@ stdenv.mkDerivation rec {
>      homepage = "https://www-fourier.ujf-grenoble.fr/~parisse/giac.html";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux ++ (optionals (!enableGUI) platforms.darwin);
> -    broken = stdenv.isDarwin && stdenv.isAarch64;
> +    # still failing 2 testcases; see https://github.com/NixOS/nixpkgs/pull/264126
> +    # broken = stdenv.isDarwin && stdenv.isAarch64;

```suggestion
```
Are those the two tests you disable in `preCheck`? If so, I think adding a brief description of the failures next to the preCheck line is best. I'm also happy with just deleting these two lines if the issues aren't critical.
