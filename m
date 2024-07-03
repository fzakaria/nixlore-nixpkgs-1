From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cuda: build with config.cudaSupport
Date: Wed, 03 Jul 2024 17:13:24 +0000
Message-ID: <324379.rc1664515003@nixpkgs.nixlore.dev>
In-Reply-To: <324379.patch.015d2ea8ad87@nixpkgs.nixlore.dev>
References: <324379@nixpkgs.nixlore.dev> <324379.patch.015d2ea8ad87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324379#discussion_r1664515003
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -1,60 +1,41 @@
> [...]
> -  release-lib = import ./release-lib.nix {
> -    inherit supportedSystems nixpkgsArgs;
> +  release-lib = import ./release-lib.nix { inherit supportedSystems nixpkgsArgs; };
> +
> +  inherit (release-lib) mapTestOn packagePlatforms pkgs;
> +
> +  jobs = {
> +    pkgs = mapTestOn (packagePlatforms pkgs);

I'm not familiar with `release-lib.nix` and hydra. Is there any reason not to do _this_?
