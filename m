From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cramjam: 2.8.3 -> 2.9.1-unstable-2025-01-04
Date: Wed, 12 Feb 2025 13:24:18 +0000
Message-ID: <381445.rc1952642034@nixpkgs.nixlore.dev>
In-Reply-To: <381445.patch.36acd90a17fd@nixpkgs.nixlore.dev>
References: <381445@nixpkgs.nixlore.dev> <381445.patch.36acd90a17fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381445#discussion_r1952642034
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
> @@ -13,29 +16,52 @@
> [...]
> +    # error: could not find native static library `isal`, perhaps an -L flag is missing?
> +    ''
> +      substituteInPlace "$cargoDepsCopy"/isal-sys-0.5.3+496255c/build.rs \
> +        --replace-fail "cargo:rustc-link-lib={}" "cargo:rustc-link-lib=dylib={}"
> +    ''
> +    # error: could not find native static library `blosc2`, perhaps an -L flag is missing?
> +    + ''
> +      substituteInPlace "$cargoDepsCopy"/blosc2-sys-0.3.1+2.15.1/build.rs \

```suggestion
      substituteInPlace "$cargoDepsCopy"/blosc2-sys-*/build.rs \
```
