From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 11:38:04 +0000
Message-ID: <271222.rc1412002180@nixpkgs.nixlore.dev>
In-Reply-To: <271222.rc1411505108@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.rc1411505108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1412002180
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -56,15 +57,6 @@ let
> [...]
> -  moduleBuildDependencies = [
> -    pahole
> -    perl
> -    libelf
> -    # module makefiles often run uname commands to find out the kernel version
> -    (buildPackages.deterministic-uname.override { inherit modDirVersion; })
> -  ] ++ optional (lib.versionAtLeast version "5.13") zstd;
> -

This just moved into the `drvAttrs` function below, because it depends on `withRust`.
