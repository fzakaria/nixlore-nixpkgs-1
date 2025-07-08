From: "nekomeowww" <nekomeowww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airi: init at 0.7.0
Date: Tue, 08 Jul 2025 02:33:27 +0000
Message-ID: <420632.rc2191353079@nixpkgs.nixlore.dev>
In-Reply-To: <420632.rc2187970342@nixpkgs.nixlore.dev>
References: <420632@nixpkgs.nixlore.dev> <420632.rc2187970342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420632#discussion_r2191353079
X-GitHub-Login: nekomeowww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airi-tamagotchi/package.nix b/pkgs/by-name/ai/airi-tamagotchi/package.nix
> @@ -0,0 +1,171 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  autoPatchelfHook,
> +  cargo-tauri,
> +  cudaPackages,

Last week I made a Nightly build pipeline, https://github.com/moeru-ai/airi/actions/runs/16132106117, but it seems `candle-core` is still asking CUDA dependency. And `candle-kernels` isn't that much portable, I am trying to migrate to pure ONNX / wgpu.
