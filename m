From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Sat, 15 Mar 2025 01:09:14 +0000
Message-ID: <389089.rc1996478340@nixpkgs.nixlore.dev>
In-Reply-To: <389089.rc1993006906@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.rc1993006906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1996478340
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    export ETTERNA_ROOT_DIR="\$HOME/.local/share/etterna"
> +    export ETTERNA_ADDITIONAL_ROOT_DIRS="$out/share/etterna"
> +    echo "HOME: \$HOME"
> +    echo "PWD: \$(pwd)"
> +    echo "ETTERNA_ADDITIONAL_ROOT_DIRS: \$ETTERNA_ADDITIONAL_ROOT_DIRS"
> +    exec $out/bin/etterna-unwrapped "\$@"
> +    EOF
> +    chmod +x $out/bin/etterna

Upstream code base seems quite clean so should be easy to fix upstream or patch ourselves so this workaround is no longer necessary. See [Etterna/Globals/StepMania.cpp](https://github.com/etternagame/etterna/blob/55b05867e98f4b58ab2b2435e54145a4f1acdc6f/src/Etterna/Globals/StepMania.cpp#L1010-L1012)

Also I haven't tested this package but logs might be broken based on [Core/Platform/PlatformUnix.cpp](https://github.com/etternagame/etterna/blob/55b05867e98f4b58ab2b2435e54145a4f1acdc6f/src/Core/Platform/PlatformUnix.cpp#L265-L283) and [Core/Misc/PlogLogger.cpp](https://github.com/etternagame/etterna/blob/55b05867e98f4b58ab2b2435e54145a4f1acdc6f/src/Core/Misc/PlogLogger.cpp#L64-L73)
