From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maven: stop overwriting maven to change jdk, use headless jdk to avoid GUI dependencies
Date: Fri, 12 Jul 2024 19:23:56 +0000
Message-ID: <326566.rc1676370619@nixpkgs.nixlore.dev>
In-Reply-To: <326566.rc1676023487@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev> <326566.rc1676023487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566#discussion_r1676370619
X-GitHub-Login: AndersonTorres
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

Can we use the @doronbehar's trick? 

```
- jdk,
+ jdk_headless,
+ jdk ? jdk_headless,
```
