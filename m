From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Sun, 12 May 2024 01:51:40 +0000
Message-ID: <310847.rc1597534202@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1597534202
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,41 @@
> [...]
> +  patchFlags = [ "-p0" ];
> +
>    installPhase = ''
>      install -Dm 555 agrep -t "$out/bin"
>      install -Dm 444 docs/* -t "$out/doc"
>    '';
> 
> -  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

Why was this removed?
