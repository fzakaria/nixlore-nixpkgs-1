From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 07:07:32 +0000
Message-ID: <294622.rc1518736930@nixpkgs.nixlore.dev>
In-Reply-To: <294622@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518736930
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/xephem/default.nix b/pkgs/applications/science/astronomy/xephem/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    rev = "v${version}";
> +    url = "https://github.com/XEphem/XEphem/archive/refs/tags/${version}.tar.gz";
> +    hash = "sha256-TuzXrWoJOAHg31DrJObPcHBXgtqR/KWKFRsqddPzL4c=";
> +  };
> +
> +  buildPhase = ''
> +    cd GUI/xephem
> +    sed -i "s|/etc/XEphem|$out/etc/XEphem|" xephem.c

Move it to `postPatch`.
