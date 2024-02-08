From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix #287288
Date: Thu, 08 Feb 2024 19:39:33 +0000
Message-ID: <287296.rc1483507740@nixpkgs.nixlore.dev>
In-Reply-To: <287296.patch.e7afa3d8026b@nixpkgs.nixlore.dev>
References: <287296@nixpkgs.nixlore.dev> <287296.patch.e7afa3d8026b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287296#discussion_r1483507740
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
> @@ -36,13 +35,27 @@ stdenv.mkDerivation rec {
> [...]
>  
>    doCheck = false; # fails 3 tests, probably needs the net
>  
> +  installPhase = ''
> +    cd zenmap
> +    python setup.py install --prefix=$out
> +    sed -i "58a sys.path.append(\"$out/lib/python${python3.sourceVersion.major}.${python3.sourceVersion.minor}/site-packages/\")" $out/bin/zenmap
> +  '';

Additions to the install phase needed for `zenmap` to work
