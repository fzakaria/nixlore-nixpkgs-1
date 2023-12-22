From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: replace the FHS paths in pkg-config files
Date: Fri, 22 Dec 2023 20:07:14 +0000
Message-ID: <275921.rc1435324643@nixpkgs.nixlore.dev>
In-Reply-To: <275921.patch.5d6136a53eea@nixpkgs.nixlore.dev>
References: <275921@nixpkgs.nixlore.dev> <275921.patch.5d6136a53eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275921#discussion_r1435324643
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -63,7 +77,9 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
>      oldAttrs: {
>        propagatedBuildInputs = [final.setupCudaHook];
>  
> -      meta = (oldAttrs.meta or {}) // {
> +      allowFHSReferences = true;

seems like we're adding a new configuration option/flag... can we document this new flag somewhere, perhaps with an example or two of its intended usage?
