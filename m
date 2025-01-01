From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Wed, 01 Jan 2025 09:14:46 +0000
Message-ID: <365493.rc1900356205@nixpkgs.nixlore.dev>
In-Reply-To: <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1900356205
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -1,83 +1,145 @@
> [...]
> +  cmakeFlags =
> +    [
> +      "-DFLB_RELEASE=Yes"
> +      "-DFLB_PREFER_SYSTEM_LIBS=Yes"
> +    ]
> +    ++ lib.optionals stdenv.cc.isClang [
> +      # `FLB_SECURITY` causes bad linker options for Clang to be set.
> +      "-DFLB_SECURITY=Off"

nit:
```suggestion
      (lib.cmakeBool "FLB_SECURITY" false)
```
