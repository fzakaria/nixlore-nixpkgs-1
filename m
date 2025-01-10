From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 10 Jan 2025 01:57:21 +0000
Message-ID: <331011.rc1909672656@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1909672656
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -1,93 +1,172 @@
> [...]
> +    # OSVersionDetectionFail when the sandbox is enabled.
> +    __impureHostDeps = lib.optionals stdenv.hostPlatform.isDarwin [
> +      "/System/Library/CoreServices/.SystemVersionPlatform.plist"
> +      "/System/Library/CoreServices/SystemVersion.plist"
> +    ];
> +
> +    preBuild = ''
> +      export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache";

```suggestion
      export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache"
```
