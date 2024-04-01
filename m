From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iscc: init at 6.2.2
Date: Mon, 01 Apr 2024 18:13:47 +0000
Message-ID: <300740.rc1546666384@nixpkgs.nixlore.dev>
In-Reply-To: <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
References: <300740@nixpkgs.nixlore.dev> <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300740#discussion_r1546666384
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    wineWow64Packages.stable
> +  ];
> +  unpackPhase = ''
> +    innoextract $src
> +  '';
> +  dontBuild = true;
> +  installPhase = ''
> +    mkdir -p $out/bin

Personal pet peeve: always quote shell variables when word splitting would break the code. (Yes, I know lots of other things would break if $out contained whitespace -- that's not the point -- the point is to write robust/correct code.)
