From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:20:27 +0000
Message-ID: <345171.rc1779749460@nixpkgs.nixlore.dev>
In-Reply-To: <345171.rc1779748431@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.rc1779748431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779749460
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -345,10 +346,11 @@ stdenv.mkDerivation (finalAttrs: {
>        flex
>        pandoc
>        pkg-config
> +      python3.pkgs.setuptools

Nope, setuptools is always used by xen, but it was dropped from default python distribution in 3.12, so this change is for 3.12+, and it is not required on 3.11, as setuptools here was implicit.
