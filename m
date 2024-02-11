From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvino: fix aarch64 build
Date: Sun, 11 Feb 2024 22:01:41 +0000
Message-ID: <288136.rc1485673141@nixpkgs.nixlore.dev>
In-Reply-To: <288136.patch.29bd717a14f2@nixpkgs.nixlore.dev>
References: <288136@nixpkgs.nixlore.dev> <288136.patch.29bd717a14f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288136#discussion_r1485673141
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
> @@ -125,8 +129,8 @@ stdenv.mkDerivation rec {
>      (cmakeBool "ENABLE_SAMPLES" false)
>  
>      # features
> -    (cmakeBool "ENABLE_INTEL_CPU" true)
> -    (cmakeBool "ENABLE_INTEL_GNA" true)
> +    (cmakeBool "ENABLE_INTEL_CPU" (! stdenv.isAarch64))
> +    (cmakeBool "ENABLE_INTEL_GNA" (! stdenv.isAarch64))

This probly also doesn't apply to other architectures so it probaly should only be trie when isx86 maybe even only on isx86_64 depending if this supports 32 bit or not

```suggestion
    (cmakeBool "ENABLE_INTEL_CPU" stdenv.isx86)
    (cmakeBool "ENABLE_INTEL_GNA" stdenv.isx86)
```
