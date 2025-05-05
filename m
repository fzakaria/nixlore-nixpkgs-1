From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Mon, 05 May 2025 18:29:37 +0000
Message-ID: <404324.rc2073963443@nixpkgs.nixlore.dev>
In-Reply-To: <404324.patch.7ff32209c5c0@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev> <404324.patch.7ff32209c5c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#discussion_r2073963443
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -8,11 +8,24 @@
> [...]
> +    aarch64-darwin = "pkl-macos-aarch64";
> +    aarch64-linux = "pkl-linux-aarch64";
> +    x86_64-darwin = "pkl-macos-amd64";
> +    x86_64-linux = "pkl-linux-amd64";
> +    java = "jpkl";
> +  };
> +  inherit (stdenv.hostPlatform) system;
> +  nativeBuild = (builtins.hasAttr system binaries) && buildNative;

Good solution to automatically choose the java version when native isn't supported. I initially wanted to suggest a change to `meta.platforms` but this works even better!
