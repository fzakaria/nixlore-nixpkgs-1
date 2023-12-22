From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovn/ovn-lts: init at 23.09.1/22.03.5, openvswitch*: improve checks
Date: Fri, 22 Dec 2023 15:42:17 +0000
Message-ID: <275850.rc1435171660@nixpkgs.nixlore.dev>
In-Reply-To: <275850.patch.32c6918ba519@nixpkgs.nixlore.dev>
References: <275850@nixpkgs.nixlore.dev> <275850.patch.32c6918ba519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275850#discussion_r1435171660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovn/generic.nix b/pkgs/by-name/ov/ovn/generic.nix
> @@ -0,0 +1,90 @@
> [...]
> +    unbound
> +    xdp-tools
> +  ];
> +
> +  buildInputs = [
> +    pkg-config
> +    python3
> +  ];

```suggestion
  nativeBuildInputs = [
    autoreconfHook
    pkg-config
    python3
  ];

  buildInputs = [
    libbpf
    libcap_ng
    numactl
    openssl
    unbound
    xdp-tools
  ];
```

Looks like you're mixing up build and runtime dependencies quite a bit.

- `nativeBuildInputs` contains most often executables and hooks that are only needed at build time
- `buildInputs` contains libraries, that the executables dynamically link at runtime

Also, after moving libraries to `buildInputs`, you don't need to specify the `dev` output any longer.
