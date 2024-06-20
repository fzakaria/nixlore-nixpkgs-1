From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbsd.libc: Create from constituent pkgs not hack
Date: Thu, 20 Jun 2024 20:05:48 +0000
Message-ID: <321301.rc1648071124@nixpkgs.nixlore.dev>
In-Reply-To: <321301.rc1648061820@nixpkgs.nixlore.dev>
References: <321301@nixpkgs.nixlore.dev> <321301.rc1648061820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321301#discussion_r1648071124
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
> @@ -28,6 +29,8 @@ lib.makeOverridable (
>          stdenvNoCC
>        else if attrs.noLibc or false then
>          stdenvNoLibc
> +      else if attrs.libc-minimal or false then

If kebab-case is preferred by convention we should probably switch noLibc and noLibcxx to that as well.
