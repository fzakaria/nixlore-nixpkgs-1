From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mongodb-7_0: init at 7.0.12
Date: Fri, 09 Aug 2024 18:40:57 +0000
Message-ID: <333258.rc1711979678@nixpkgs.nixlore.dev>
In-Reply-To: <333258.patch.a85fca2b66bb@nixpkgs.nixlore.dev>
References: <333258@nixpkgs.nixlore.dev> <333258.patch.a85fca2b66bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333258#discussion_r1711979678
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25586,6 +25586,19 @@ with pkgs;
> [...]
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
> +    stdenv = if stdenv.isDarwin then
> +      darwin.apple_sdk_11_0.stdenv.override (old: {
> +        hostPlatform = old.hostPlatform // { darwinMinVersion = "10.14"; };
> +        buildPlatform = old.buildPlatform // { darwinMinVersion = "10.14"; };
> +        targetPlatform = old.targetPlatform // { darwinMinVersion = "10.14"; };
> +      }) else
> +      if stdenv.cc.isClang then llvmPackages.stdenv else gcc12Stdenv;

```suggestion
      if stdenv.cc.isClang then llvmPackages.stdenv else gcc14Stdenv;
```
