From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc.libgcc: compare host and target platforms, rather than their triples
Date: Thu, 02 Nov 2023 14:15:20 +0000
Message-ID: <264976.rc1380215481@nixpkgs.nixlore.dev>
In-Reply-To: <264976.rc1380213796@nixpkgs.nixlore.dev>
References: <264976@nixpkgs.nixlore.dev> <264976.rc1380213796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264976#discussion_r1380215481
X-GitHub-Login: Ericson2314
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

If we just skip this, everything else looks good to me.
