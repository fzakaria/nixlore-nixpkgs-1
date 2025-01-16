From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 16 Jan 2025 22:28:34 +0000
Message-ID: <365057.rc1919320728@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1919272113@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1919272113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1919320728
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -91,7 +95,26 @@ let
> [...]
> +      else if final.toolchain == "apple" then
> +        "apple"
> +      else "gnu";
> +
> +      libcxx =
> +        /**/ if final.toolchain == "llvm" then "libcxx"
> +        else if final.toolchain == "gnu" then "libstdcxx"
> +        else null;

I’m not too fussed about the name; `cxxlib` seems consistent with the other choices in this PR. (That result seems consistent to me, though? `aarch64-linux` doesn’t use `libc++`, so `stdenv.cc.libcxx` is `null`.)
