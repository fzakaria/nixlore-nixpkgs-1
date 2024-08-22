From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Thu, 22 Aug 2024 13:44:55 +0000
Message-ID: <328873.rc1727091539@nixpkgs.nixlore.dev>
In-Reply-To: <328873.patch.6c437afe2cee@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev> <328873.patch.6c437afe2cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#discussion_r1727091539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    [
> +      glib
> +      json_c
> +      libvirt
> +    ]
> +    ++ (lib.lists.optional xenSupport xen-slim)
> +    ++ (lib.lists.optional (!legacyKVM) libkvmi)
> +    ++ (lib.lists.optional withVMIFS fuse);

```suggestion
    ]
    ++ lib.optional xenSupport xen-slim
    ++ lib.optional (!legacyKVM) libkvmi
    ++ lib.optional withVMIFS fuse;
```
