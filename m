From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 09:41:29 +0000
Message-ID: <368726.rc1898881830@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898877482@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898877482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898881830
X-GitHub-Login: getchoo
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

[It was asked for previously](https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898402912). I think it would also make sense to expose this directly, as the way we override `zig.hook` makes it difficult to change this flag directly

I've also found it useful in iterating on this expression at least :p
