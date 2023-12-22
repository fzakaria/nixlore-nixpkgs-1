From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: replace the FHS paths in pkg-config files
Date: Fri, 22 Dec 2023 21:10:17 +0000
Message-ID: <275921.rc1435348112@nixpkgs.nixlore.dev>
In-Reply-To: <275921.rc1435320831@nixpkgs.nixlore.dev>
References: <275921@nixpkgs.nixlore.dev> <275921.rc1435320831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275921#discussion_r1435348112
X-GitHub-Login: SomeoneSerge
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
> +
> +      meta = (oldAttrs.meta or { }) // {

I'm afraid we'll have more of those, because nixfmt (which we started using with the jetson PR) hasn't stabilized yet
