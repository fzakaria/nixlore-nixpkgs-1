From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: be extremely principled about cross builds
Date: Tue, 24 Dec 2024 10:04:37 +0000
Message-ID: <356769.rc1896616824@nixpkgs.nixlore.dev>
In-Reply-To: <356769.patch.f5a5ea457964@nixpkgs.nixlore.dev>
References: <356769@nixpkgs.nixlore.dev> <356769.patch.f5a5ea457964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356769#discussion_r1896616824
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -199,15 +190,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ++ (
> +      if (llvmShared.stdenv.hostPlatform == llvmShared.stdenv.buildPlatform) then
> +        [
> +          "${setHost}.llvm-config=${llvmShared.dev}/bin/llvm-config"
> +        ]
> +      else
> +        [
> +          "${setHost}.llvm-config=${llvmShared.dev}/bin/llvm-config-native"

I wonder if we should always create llvm-config-native, even in non-cross builds… This is fine for now though!
