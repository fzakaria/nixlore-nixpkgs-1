From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maven: stop overwriting maven to change jdk, use headless jdk to avoid GUI dependencies
Date: Mon, 15 Jul 2024 12:52:07 +0000
Message-ID: <326566.rc1677781213@nixpkgs.nixlore.dev>
In-Reply-To: <326566.rc1676023487@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev> <326566.rc1676023487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566#discussion_r1677781213
X-GitHub-Login: SuperSandro2000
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

> It's common in Nixpkgs to do `maven.override { jdk = someJdk; }`, though.

That is probably only required because we set JAVA_HOME in the wrapper. We shouldn't be required to rebuild the entire package just for that.
