From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcpkg: 2025.02.14 -> 2025.04.09
Date: Mon, 12 May 2025 17:12:52 +0000
Message-ID: <393542.rc2085113653@nixpkgs.nixlore.dev>
In-Reply-To: <393542.rc2084976336@nixpkgs.nixlore.dev>
References: <393542@nixpkgs.nixlore.dev> <393542.rc2084976336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393542#discussion_r2085113653
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -32,26 +34,36 @@
> [...]
> -    patches = [
> -      # Install imgui into split outputs:
> -      (fetchpatch {
> +    patches = lib.optionals vcpkgRevs.postSdl3 [
> +      # This patch was not accepted mainstream, as out-of-scope
> +      # and also to not encourage dependencies between Nixpkgs and Vcpkg.
> +      # Currently @SomeoneSerge is responsible for rebasing it when necessary.
> +      # Consider vendoring instead?

I don't think applying patches to a vcpkg ports is a scalable solution to provide a CMake package for imgui. I looked more in depth and it seem we're borrowing vcpkg's CMake script to build imgui while upstream imgui does not offer a CMake package. Vcpkg cmake scripts are not meant to be used outside of vcpkg at all, and looking now upstream made the right choice to refuse the patch.

Honestly, I think we should not copy the vcpkg cmake script just to patch it, and instead we should provide our own CMake build script and update it as we need it. It would also remove an artificial dependency on the vcpkg package while keeping the feature you implemented. What do you think?

The following is probably a bit outside of the scope of this conversation, but I think the imgui nix package shouldn't try to expose a CMake package when imgui upstream does not support it and is not documented by upstream. If vcpkg's script makes it easier to use, then I would say the package wanting to use imgui with vcpkg's CMake script should use vcpkg as documented, then use the CMake package as documented. 

On another note, the imgui community already wrote a [single file CMake build script](https://gist.github.com/rokups/f771217b2d530d170db5cb1e08e9a8f4) and they also have an active PR https://github.com/ocornut/imgui/pull/3027 to add CMake right into imgui itself. Both solution don't need vcpkg and I think they are more suitable than the vcpkg specific build script.
