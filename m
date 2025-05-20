From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Tue, 20 May 2025 09:48:32 +0000
Message-ID: <409005.rc2097527416@nixpkgs.nixlore.dev>
In-Reply-To: <409005.patch.dbe1d0675699@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev> <409005.patch.dbe1d0675699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#discussion_r2097527416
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

An alternative way to fix access to `libGL.so.1` is shown [here](https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2888150127). However, I think it's good to keep the approaches consistent. I also experimented with `substituteInPlace` for both  vulkan & libGL but could not reproduce the [missing-vulkan issue](https://github.com/NixOS/nixpkgs/pull/313390) so I rather kept it as is.
