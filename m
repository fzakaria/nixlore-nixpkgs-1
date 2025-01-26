From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 3.1.19 -> 4.1.1
Date: Sun, 26 Jan 2025 17:21:38 +0000
Message-ID: <375412.rc1929824717@nixpkgs.nixlore.dev>
In-Reply-To: <375412.rc1929801963@nixpkgs.nixlore.dev>
References: <375412@nixpkgs.nixlore.dev> <375412.rc1929801963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375412#discussion_r1929824717
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -47,26 +51,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postInstall = ''
> -    sed -i -e "s%/usr/bin/env python%${python3}/bin/python3%" $out/bin/afpstats
> -    buildPythonPath ${python3.pkgs.dbus-python}
> -    patchPythonScript $out/bin/afpstats
> -  '';
> -
> -  enableParallelBuilding = true;
> +  enableParallelBuilding = false;

Thank you. Would be good to add a link to that issue in a comment next to `enableParallelBuilding = false` :)
