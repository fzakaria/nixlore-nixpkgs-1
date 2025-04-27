From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Sun, 27 Apr 2025 10:29:14 +0000
Message-ID: <396644.rc2062587694@nixpkgs.nixlore.dev>
In-Reply-To: <396644.rc2061816337@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.rc2061816337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2062587694
X-GitHub-Login: griffi-gh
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

i mean... it expects a path to a wasi-sdk binary, idk.  
also there's still the issue of nixpkgs not supporting DotNET Workloads feature (which is required for experimental wasm support in C#)
