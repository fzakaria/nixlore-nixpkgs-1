From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Wed, 31 Jan 2024 18:56:27 +0000
Message-ID: <284010.rc1473321272@nixpkgs.nixlore.dev>
In-Reply-To: <284010.rc1468820597@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.rc1468820597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1473321272
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    curl
> +    pkg-config
> +    protobuf
> +    rustPlatform.bindgenHook
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild.xcrun

Thanks to https://github.com/zed-industries/zed/pull/7148 the `gpui` crate is no blocker anymore when using `buildFeatures = ["gpui/runtime_shaders"];` in Nix. Now the next problem we have to solve is the `live_kit_client` crate which [depends on Swift code and packages](https://github.com/zed-industries/zed/blob/main/crates/live_kit_client/build.rs).
