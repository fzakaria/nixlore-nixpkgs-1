From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: 3.62.1 -> 3.64.0
Date: Mon, 24 Mar 2025 13:41:07 +0000
Message-ID: <392230.rc2010206654@nixpkgs.nixlore.dev>
In-Reply-To: <392230.patch.eee5fd9ffa7d@nixpkgs.nixlore.dev>
References: <392230@nixpkgs.nixlore.dev> <392230.patch.eee5fd9ffa7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392230#discussion_r2010206654
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
> @@ -58,38 +56,14 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    substituteInPlace $out/share/lms/lms.conf --replace-fail "/usr/bin/ffmpeg" "${ffmpeg}/bin/ffmpeg"
> +    substituteInPlace $out/share/lms/lms.conf --replace-fail "/usr/bin/ffmpeg" "${lib.getExe ffmpeg}"

I haven't used `lib.getExe` before. How does it work? 
Specially with packages that have multiple binary files (like ffmpeg,ffplay,...)
