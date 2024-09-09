From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Mon, 09 Sep 2024 08:02:34 +0000
Message-ID: <328873.rc1749767581@nixpkgs.nixlore.dev>
In-Reply-To: <328873.patch.6c437afe2cee@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev> <328873.patch.6c437afe2cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#discussion_r1749767581
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    ++ lib.optional xenSupport xen-slim
> +    ++ lib.optional (!legacyKVM) libkvmi
> +    ++ lib.optional withVMIFS fuse;
> +
> +  configureFlags =
> +    lib.optional (!xenSupport) "--disable-xen"
> +    ++ lib.optional legacyKVM "--enable-kvm-legacy"
> +    ++ lib.optional withVMIFS "--enable-vmifs";

```suggestion
    ++ lib.optionals xenSupport [ xen-slim ]
    ++ lib.optionals (!legacyKVM) [ libkvmi ]
    ++ lib.optionals withVMIFS [ fuse ];

  configureFlags =
    lib.optionals (!xenSupport) [ "--disable-xen" ]
    ++ lib.optionals legacyKVM [ "--enable-kvm-legacy" ]
    ++ lib.optionals withVMIFS [ "--enable-vmifs" ];
```
