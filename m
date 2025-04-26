From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Sat, 26 Apr 2025 23:26:04 +0000
Message-ID: <396644.rc2061816337@nixpkgs.nixlore.dev>
In-Reply-To: <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2061816337
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  nix-update-script,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  # TODO: build from source; i gave up on it for now
> +  # (my previous attempt can be found at the griffi-gh:pixieditor-src branch)
> +  # - nixpkgs seemingly does not support building .NET projects that use workloads
> +  #   PixiEditor requires `wasi-experimental` and `wasm-tools`
> +  # - `wasi-sdk` is not packaged on nixpkgs, although there's a binary build avaiable here:

Correct me if I'm wrong, I'm no wasm dev, but wasi-sdk claims to just be a wrapper around Clang, LLVM, and wasi-libc, all of which I believe are already in nixpkgs, is that not enough for it?
