From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 10 Jan 2025 04:43:24 +0000
Message-ID: <331011.rc1909822355@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1909672656@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1909672656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1909822355
X-GitHub-Login: RossComputerGuy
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

Done
