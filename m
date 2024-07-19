From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 16.0.0 -> 17.0.0
Date: Fri, 19 Jul 2024 23:52:01 +0000
Message-ID: <328203.rc1685156283@nixpkgs.nixlore.dev>
In-Reply-To: <328203.rc1683373305@nixpkgs.nixlore.dev>
References: <328203@nixpkgs.nixlore.dev> <328203.rc1683373305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328203#discussion_r1685156283
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
> @@ -80,14 +80,16 @@ let
> [...]
>    pname = "arrow-cpp";
> -  version = "16.0.0";
> +  version = "17.0.0";
>  
> -  src = fetchurl {
> -    url = "mirror://apache/arrow/arrow-${finalAttrs.version}/apache-arrow-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-n0BRrpRzyXmR2a+AHi+UrjRVBncZyn+QuBN/nppwC40=";
> +  src = fetchFromGitHub {

To my best understanding, it uses `fetchzip`, which, unlike `fetchurl` doesn't know the hash of the tarball itself, only hash of the unpacked contents. We don't expect apache repos to be removed, so it's probably okay this way too.
