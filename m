From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Wed, 11 Jun 2025 04:18:49 +0000
Message-ID: <409005.rc2139158652@nixpkgs.nixlore.dev>
In-Reply-To: <409005.rc2097527416@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev> <409005.rc2097527416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#discussion_r2139158652
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -389,15 +389,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
> -    # the source code (see postPatch).
>      + optionalString (!headless && !enableHardening) ''
>        wrapQtApp $out/libexec/virtualbox/VirtualBoxVM \
> -         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"
> +         --prefix LD_LIBRARY_PATH : "${
> +           lib.makeLibraryPath [
> +             libGL

I'll give that a try.
