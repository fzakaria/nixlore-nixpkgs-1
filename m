From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 29 Jan 2024 21:19:37 +0000
Message-ID: <284010.rc1470229915@nixpkgs.nixlore.dev>
In-Reply-To: <284010.rc1468820597@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.rc1468820597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1470229915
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

I also replied to your message on the Matrix Nix on MacOS room, but to repeat it for the public here, we basically have two options despite the `darwin.xcode` one (which we should avoid as it wouldn't allow building this package in hydra):

1. Precompile the shaders ourselves and include the output in nixpkgs. There apparently is a precedent for that for other proprietary tools that can't be shipped by nixpkgs but where the output is perfectly fine license wise.
2. Patch Zed's GPUI crate to load the shader code from source at runtime. I already played around with this myself and think this would be the preferred solution. There are two ways to accomplish this. The first is providing a pull request to the zed repository that adds a feature flag that a) turns off precompiling shaders in `build.rs` and b) uses Metal's API for loading shaders from source inside the gpui source code. If this pull request is rejected, the alternative is to include a patch here inside nixpkgs that does the same in-place instead of using feature flags.
