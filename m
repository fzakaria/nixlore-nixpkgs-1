From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: Fix unsupported hardening flags & rename `androidndkPkgs_23b`
Date: Sun, 21 Jul 2024 05:02:24 +0000
Message-ID: <328791.rc1685641016@nixpkgs.nixlore.dev>
In-Reply-To: <328791.patch.8d709fa3c65e@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev> <328791.patch.8d709fa3c65e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791#discussion_r1685641016
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -63,6 +63,7 @@ rec {
>      passthru = {
>        inherit targetPrefix;
>        isClang = true; # clang based cc, but bintools ld
> +      hardeningUnsupportedFlags = llvmPackages.clang.cc.hardeningUnsupportedFlagsByTargetPlatform;

```suggestion
      Inherit (llvmPackages.clang.cc) hardeningUnsupportedFlagsByTargetPlatform;
```

somehow I changed this between testing and commiting...
