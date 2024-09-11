From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgrapheme: fix cross compilation
Date: Wed, 11 Sep 2024 20:56:37 +0000
Message-ID: <339568.rc1755596909@nixpkgs.nixlore.dev>
In-Reply-To: <339568.rc1753022432@nixpkgs.nixlore.dev>
References: <339568@nixpkgs.nixlore.dev> <339568.rc1753022432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339568#discussion_r1755596909
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgrapheme/package.nix b/pkgs/by-name/li/libgrapheme/package.nix
> @@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-pou93edr1Vul1kEWzl5CoT3wRcgcCFLemrYIlqoUMSU=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace configure \
> +      --replace-fail "uname" "echo ${stdenv.hostPlatform.uname.system}"

True, I left a comment in https://github.com/NixOS/nixpkgs/pull/310385/files#r1755589455

For now you can do `(deterministic-uname.override { forPlatform = stdenv.hostPlatform; })`
