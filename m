From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 08:01:10 +0000
Message-ID: <406531.rc2088323574@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087723419@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087723419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2088323574
X-GitHub-Login: ConnorBaker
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

> Parts like this (or, say, `redistNames`) can be derived from JSON, unlike e.g. the compatibility tables or the gencode lists.

Yes, things like `redistSystems` could be derived, but some of them I'm not so sure about. For example, TensorRT -- there's still no redistrib manifest for it, so I resorted to making my own: https://github.com/ConnorBaker/cuda-packages/tree/main/pkgs/development/cuda-modules/manifests/tensorrt. How would we handle things which can be *mostly* derived (like `redistNames`)?

> If we merge the db PR after cudaLib, I'd like to keep this file in place and include into the "db" without modification (except for removing the derivable bits maybe). Is there a name we could give this, other than `data.nix`, suggestive of it being the "human-maintained knowledge" as opposed to the derived/code-generated stuff?

Hmm... I personally would put derived data in a `derived.nix` file.

I get what you're saying about the name `data.nix` -- it's certainly not clear from the name alone that it is "human-maintained knowledge" which needs to be kept up to date... and... tended to? Like a garden? It's not the sole thing we'd need to create the package set, so I'd be hesitant to call it `seed.nix`... hell we could split the `nvccCompatibilities` and `cudaCapabilityToInfo` into their own files under a `data` directory and just name them as such (so the current `data.nix` becomes `data/default.nix`).
