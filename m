From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hap-py: init 0.3.15
Date: Sat, 30 Mar 2024 13:34:31 +0000
Message-ID: <283881.rc1545367066@nixpkgs.nixlore.dev>
In-Reply-To: <283881.rc1542166310@nixpkgs.nixlore.dev>
References: <283881@nixpkgs.nixlore.dev> <283881.rc1542166310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283881#discussion_r1545367066
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    zlib
> +  ];
> +  nativeBuildInputs = [ pkgs.makeWrapper ];
> +  propagatedBuildInputs = runtime;
> +  postFixup = ''
> +    wrapProgram $out/bin/hap.py \
> +      --set PATH ${lib.makeBinPath runtime}
> +       --add-flags "--engine-vcfeval-path=${rtg-tools}/bin/rtg

rtg-tools is the subject of a new PR that you also reviewed  #23039
