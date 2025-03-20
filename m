From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexio: 1.0-RC1 -> 1.1, remove python2
Date: Thu, 20 Mar 2025 17:50:05 +0000
Message-ID: <389883.rc2006164818@nixpkgs.nixlore.dev>
In-Reply-To: <389883.patch.49a729cc22db@nixpkgs.nixlore.dev>
References: <389883@nixpkgs.nixlore.dev> <389883.patch.49a729cc22db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389883#discussion_r2006164818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexio/package.nix b/pkgs/by-name/he/hexio/package.nix
> @@ -1,32 +1,37 @@
> [...]
>      pth
> -    python2
>    ];
>  
> -  patchPhase = ''
> +  postPatch = ''
>      substituteInPlace Makefile \
>        --replace '-I/usr/local/include/PCSC/' '-I${lib.getDev pcsclite}/include/PCSC/' \

Can we use --replace-fail?
