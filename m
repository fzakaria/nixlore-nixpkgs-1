From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: enable cross-compilation
Date: Tue, 05 Mar 2024 18:16:56 +0000
Message-ID: <292608.rc1513295430@nixpkgs.nixlore.dev>
In-Reply-To: <292608.rc1513268721@nixpkgs.nixlore.dev>
References: <292608@nixpkgs.nixlore.dev> <292608.rc1513268721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292608#discussion_r1513295430
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -32,6 +33,10 @@ in
>  
>  let
>    arch = stdenv.hostPlatform.uname.processor;
> +  qbePlatform =
> +    if arch == "x86_64" then "amd64_sysv"
> +    else if arch == "aarch64" then "arm64"
> +    else "rv64";

Applied this patch.
