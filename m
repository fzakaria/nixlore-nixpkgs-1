From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.27.5 -> 1.30.1
Date: Wed, 24 Apr 2024 13:15:13 +0000
Message-ID: <306529.rc1577865933@nixpkgs.nixlore.dev>
In-Reply-To: <306529.patch.975307f7ca63@nixpkgs.nixlore.dev>
References: <306529@nixpkgs.nixlore.dev> <306529.patch.975307f7ca63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306529#discussion_r1577865933
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -172,6 +168,14 @@ buildBazelPackage {
> [...]
>  
> +    # undefined reference to 'grpc_core::*Metadata*::*Memento*
> +    #
> +    # During linking of the final binary, we see undefined references to grpc_core related symbols.
> +    # The missing symbols would be instantiations of a template class from https://github.com/grpc/grpc/blob/v1.59.4/src/core/lib/transport/metadata_batch.h
> +    # "ParseMemento" and "MementoToValue" are only implemented for some types
> +    # and appear unused and unimplemented for the undefined cases reported by the linker.
> +    "--linkopt=-Wl,--unresolved-symbols=ignore-in-object-files"

Here is the output containing all undefined symbols. If someone understands why this happens, I would be happy to apply a cleaner fix.

https://gist.github.com/malt3/37745a0c97966f09b997be201770d7be
