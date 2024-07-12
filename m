From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maven: stop overwriting maven to change jdk, use headless jdk to avoid GUI dependencies
Date: Fri, 12 Jul 2024 14:33:25 +0000
Message-ID: <326566.rc1676023487@nixpkgs.nixlore.dev>
In-Reply-To: <326566.patch.ea0bc3224593@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev> <326566.patch.ea0bc3224593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566#discussion_r1676023487
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
> @@ -2,13 +2,13 @@
>    lib,
>    callPackage,
>    fetchurl,
> -  jdk,
> +  jdk_headless,

It's common in Nixpkgs to do `maven.override { jdk = someJdk; }`, though. Could we move it to `all-packages.nix`?
