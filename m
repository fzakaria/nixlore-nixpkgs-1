From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: avoid using unspliced dependency
Date: Mon, 06 Nov 2023 03:26:59 +0000
Message-ID: <265162.rc1382748821@nixpkgs.nixlore.dev>
In-Reply-To: <265162.patch.667a1ad447fc@nixpkgs.nixlore.dev>
References: <265162@nixpkgs.nixlore.dev> <265162.patch.667a1ad447fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265162#discussion_r1382748821
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    # Note: Bison is needed because the patches above modify parse.y.
> -  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  depsBuildBuild = [ stdenv ];

I don't think this will work? how would `stdenv` become `stdenv.cc`?
if it works then it shouldn't work.
