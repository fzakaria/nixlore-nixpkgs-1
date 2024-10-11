From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Fri, 11 Oct 2024 21:09:02 +0000
Message-ID: <346281.rc1797425145@nixpkgs.nixlore.dev>
In-Reply-To: <346281.rc1797343583@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.rc1797343583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797425145
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +let
> +  dpdk' = dpdk.overrideAttrs (old: {
> +    mesonFlags = old.mesonFlags ++ [ "-Denable_driver_sdk=true" ];
> +  });
> +
> +  rdma-core' = rdma-core.overrideAttrs (old: {
> +    cmakeFlags = old.cmakeFlags ++ [
> +      "-DENABLE_STATIC=1"

The RDMA plugin is [hardcoded](https://github.com/FDio/vpp/blob/a7e01a83beadc70d94be64c89cf091aaa941d3d8/src/plugins/rdma/CMakeLists.txt#L21-L22) to use static libs, it might change in the future but currently it's necessary to link it statically.
