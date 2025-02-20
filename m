From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 3.7.13 -> 4.0.0
Date: Thu, 20 Feb 2025 18:21:43 +0000
Message-ID: <382884.rc1964130718@nixpkgs.nixlore.dev>
In-Reply-To: <382884.rc1964077608@nixpkgs.nixlore.dev>
References: <382884@nixpkgs.nixlore.dev> <382884.rc1964077608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382884#discussion_r1964130718
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -29,111 +28,81 @@ in
> [...]
> +    mkBin zipline server
> +    mkBin ziplinectl ctl
> +
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    find $out -name libvips-cpp.so.42 -print0 | while read -d $'\0' libvips; do

There are at least two (see https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13439969913/job/37551655506#step:6:2113), I don't know if hardcoding makes sense here
