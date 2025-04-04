From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-pdf: misc improvements in package, module, vmtest
Date: Fri, 04 Apr 2025 10:22:38 +0000
Message-ID: <387364.rc2028546303@nixpkgs.nixlore.dev>
In-Reply-To: <387364.rc2027911765@nixpkgs.nixlore.dev>
References: <387364@nixpkgs.nixlore.dev> <387364.rc2027911765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387364#discussion_r2028546303
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix b/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation {
>    buildInputs = [ cups ];
>  
>    postPatch = ''
> -    sed -r 's|(gscall, size, ")cp |\1${coreutils}/bin/cp |' cups-pdf.c -i
> +    sed -r 's|(gscall, size, ")cp |\1${lib.getExe' coreutils "cp"} |' cups-pdf.c -i

Done.  Reducing the "discovery string" is a bit risky, but your suggestion still looks passable to me (I've also added an explanation to this effect to the commit message).
