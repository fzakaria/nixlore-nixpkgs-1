From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovn/ovn-lts: init at 23.09.1/22.03.5, openvswitch*: improve checks
Date: Fri, 22 Dec 2023 22:47:16 +0000
Message-ID: <275850.rc1435374511@nixpkgs.nixlore.dev>
In-Reply-To: <275850.rc1435360222@nixpkgs.nixlore.dev>
References: <275850@nixpkgs.nixlore.dev> <275850.rc1435360222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275850#discussion_r1435374511
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovn/generic.nix b/pkgs/by-name/ov/ovn/generic.nix
> @@ -0,0 +1,92 @@
> [...]
> +    libcap_ng
> +    numactl
> +    openssl
> +    unbound
> +    xdp-tools
> +  ];
> +
> +  # need to build the ovs submodule first

It needs a copy of the source and a build output. The installed output we generate from ovs is not sufficient for the latter. I’ve explored a few different options including using the ovs src or even creating an extra artifact from the ovs build. What sold me on using the submodule is issues matching the expected version. Even the LTS build assumes a much newer ovs than the ovs LTS, which surprised me. 

I can revisit if desired, but using the submodule will always ensure we are building it with the same ovs rev they are.
