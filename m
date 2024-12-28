From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 09:03:04 +0000
Message-ID: <368726.rc1898877482@nixpkgs.nixlore.dev>
In-Reply-To: <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898877482
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,226 @@
> [...]
> +      linux = "gtk";
> +      windows = "glfw";
> +    }
> +    .${stdenv.hostPlatform.parsed.kernel.name} or "none",
> +  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/font/main.zig#L94
> +  fontBackend ? if stdenv.hostPlatform.isDarwin then "coretext" else "fontconfig_freetype",
> +  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/PACKAGING.md#build-options
> +  optimizeLevel ? "ReleaseFast",

Do we really need this? It doesn't sound like any user could possibly want to use anything but ReleaseFast.
