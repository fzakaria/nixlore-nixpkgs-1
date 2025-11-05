From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Wed, 05 Nov 2025 16:49:27 +0000
Message-ID: <414558.rc2495329695@nixpkgs.nixlore.dev>
In-Reply-To: <414558.rc2495313850@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.rc2495313850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2495329695
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -335,6 +335,22 @@ rec {
>              }
>        );
>  
> +  useWildLinker =
> +    stdenv:
> +    if !stdenv.targetPlatform.isLinux then
> +      throw "Wild only supports Linux hosts"

It can only run on Linux and it can only target linux.
