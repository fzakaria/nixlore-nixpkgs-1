From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Mon, 05 May 2025 10:45:12 +0000
Message-ID: <404324.rc2073222125@nixpkgs.nixlore.dev>
In-Reply-To: <404324.patch.7ff32209c5c0@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev> <404324.patch.7ff32209c5c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#discussion_r2073222125
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -52,7 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = !(stdenv.hostPlatform.isDarwin);
>  
> +  gradleCheckTask = [
> +    "verifyGraalVmAarch64"
> +    "verifyGraalVmAmd64"
> +  ];

```suggestion
  gradleCheckTask = if nativeBuild then "testNative" else "test";
```
