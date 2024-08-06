From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsncd: unstable-2024-03-18 -> unstable-2024-08-06
Date: Tue, 06 Aug 2024 16:54:56 +0000
Message-ID: <332688.rc1705852823@nixpkgs.nixlore.dev>
In-Reply-To: <332688.patch.18ee1a3515ff@nixpkgs.nixlore.dev>
References: <332688@nixpkgs.nixlore.dev> <332688.patch.18ee1a3515ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332688#discussion_r1705852823
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nsncd/default.nix b/pkgs/os-specific/linux/nsncd/default.nix
> @@ -2,21 +2,27 @@
> [...]
>  
> -  cargoHash = "sha256-i1rmc5wxtc631hZy2oM4d6r7od0w8GrG7+/pdM6Gqco=";
> +  cargoHash = "sha256-06fbzx+rqO4k1Cm/UaLk5SRs1wWPSpOG/qCie4c/nPQ=";
> +
> +  # TOREMOVE when https://github.com/twosigma/nsncd/pull/119 gets merged.
> +  cargoPatches = [
> +    ./0001-cargo-bump.patch
> +    ./0002-ignored-unused-hostent-field.patch

Might be nicer to avoid a vendored patch with

```nix
RUSTFLAGS = "-A dead_code";
```
