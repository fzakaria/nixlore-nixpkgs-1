From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovn/ovn-lts: init at 23.09.1/22.03.5, openvswitch*: improve checks
Date: Fri, 22 Dec 2023 15:43:43 +0000
Message-ID: <275850.rc1435172624@nixpkgs.nixlore.dev>
In-Reply-To: <275850.patch.32c6918ba519@nixpkgs.nixlore.dev>
References: <275850@nixpkgs.nixlore.dev> <275850.patch.32c6918ba519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275850#discussion_r1435172624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovn/generic.nix b/pkgs/by-name/ov/ovn/generic.nix
> @@ -0,0 +1,90 @@
> [...]
> +  # need to build the ovs submodule first
> +  preConfigure = ''
> +    cd ovs
> +    ./boot.sh
> +    ./configure
> +    make -j $NIX_BUILD_CORES
> +    cd ..
> +  '';

```suggestion
  preConfigure = ''
    pushd ovs
    ./boot.sh
    ./configure
    make -j $NIX_BUILD_CORES
    popd
  '';
```

I think pushd/popd have the better semantics for moving in and out of a directory.
