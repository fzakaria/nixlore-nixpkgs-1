From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 14:31:28 +0000
Message-ID: <406531.rc2089097256@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087723419@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087723419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2089097256
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/lib/data.nix b/pkgs/development/cuda-modules/lib/data.nix
> @@ -0,0 +1,690 @@
> [...]
> +    ```
> +  */
> +  redistSystems = [
> +    "linux-aarch64"
> +    "linux-all" # Taken to mean all other linux systems
> +    "linux-sbsa"
> +    "linux-x86_64"
> +    "source" # Source-agnostic platform

> Yes, things like redistSystems could be derived, but some of them I'm not so sure about. For example, TensorRT -- there's still no redistrib manifest for it,

Well that's why the derived stuff is extended with the "human knowledge" (or the other way around if you prefer). Regarding platforms, at the moment the derived list doesn't seem to miss any (it's a superset because of ppc and windows stuff): https://cuda-index.someonex.net/sidx?sql=SELECT%0D%0A++DISTINCT+plat.str+AS+platform%0D%0AFROM%0D%0A++CudaArtifact+AS+ca%0D%0A++LEFT+JOIN+Str+AS+plat+ON+ca.platform+%3D+plat.id (also https://cuda-index.someonex.net/sidx/cuda_platforms for where they come from)
