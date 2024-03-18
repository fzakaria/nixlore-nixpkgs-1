From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with` in `pkgs/development/compilers/gcc`
Date: Mon, 18 Mar 2024 22:41:24 +0000
Message-ID: <295975.rc1529393112@nixpkgs.nixlore.dev>
In-Reply-To: <295975.patch.f29b5bc9b530@nixpkgs.nixlore.dev>
References: <295975@nixpkgs.nixlore.dev> <295975.patch.f29b5bc9b530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295975#discussion_r1529393112
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -48,19 +48,37 @@
>  }:
>  
>  let
> -  versions = import ./versions.nix;

renamed to `gccVersions` so as not to conflict with `lib.versions` which was also used in this file.
