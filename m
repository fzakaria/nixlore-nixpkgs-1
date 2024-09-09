From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Mon, 09 Sep 2024 10:53:57 +0000
Message-ID: <328873.rc1750037859@nixpkgs.nixlore.dev>
In-Reply-To: <328873.rc1749767581@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev> <328873.rc1749767581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#discussion_r1750037859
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

For multiple reasons:

1) For helping newcomers reading this code; `lib.optional` wraps the value in a list implicitly, while `lib.optionals` does it explicitly.
2) `configureFlags` is a list, therefore, it makes more sense to specify the brackets explicitly since we're using `++` too.
3) A singleton list using `lib.optional` makes it harder to have multiple items in the list (it could happen in the future). Therefore, using `lib.optionals` makes those changes easier and more straightforward.
