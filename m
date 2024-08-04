From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sun, 04 Aug 2024 18:06:57 +0000
Message-ID: <307132.rc1703329503@nixpkgs.nixlore.dev>
In-Reply-To: <307132.rc1694359438@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev> <307132.rc1694359438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#discussion_r1703329503
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vtune-sepdk/default.nix b/pkgs/os-specific/linux/vtune-sepdk/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    shadow
> +    su
> +    which
> +  ];
> +  libexecDir = "\${out}/libexec/vtune-sepdk";
> +  modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86";
> +  version_majmin = builtins.head (
> +    builtins.match "([0-9]+\.[0-9]+)\.[0-9]+" intel-oneapi-vtune.version

Fixed.

---
For the reference, I've took this (anti-)pattern from `libcutl`.
https://github.com/NixOS/nixpkgs/blob/79723dbb2ad738817e2a1a52d2954def4bb1f004/pkgs/development/libraries/libcutl/default.nix#L24
I've fixed it for `libcutl` as well: #332257.
