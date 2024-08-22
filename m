From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Thu, 22 Aug 2024 12:35:20 +0000
Message-ID: <332733.rc1726973116@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1726973116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -3,26 +3,21 @@
> [...]
>    unpackPhase = ''
> -    runHook preUnpack
> -
> -    ar x $src
> -    tar -I ${zstd}/bin/zstd -xvf data.tar.zst
> -
> -    runHook postUnpack
> +    ${dpkg}/bin/dpkg -x $src ./

dpkg should go in nativeBuildInputs instead
