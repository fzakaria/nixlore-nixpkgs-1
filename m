From: "alliumm" <alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: 3.62.1 -> 3.64.0
Date: Mon, 24 Mar 2025 15:47:48 +0000
Message-ID: <392230.rc2010449335@nixpkgs.nixlore.dev>
In-Reply-To: <392230.rc2010206654@nixpkgs.nixlore.dev>
References: <392230@nixpkgs.nixlore.dev> <392230.rc2010206654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392230#discussion_r2010449335
X-GitHub-Login: alliumm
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

`lib.getExe` returns the path to the binary specified in the package's `meta.mainProgram`. 

https://noogle.dev/f/lib/getExe
