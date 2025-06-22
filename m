From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Sun, 22 Jun 2025 17:14:07 +0000
Message-ID: <396177.rc2160408725@nixpkgs.nixlore.dev>
In-Reply-To: <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2160408725
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,119 @@
> [...]
> +          extraStructuredConfig = with lib.kernel; {
> +            SECURITY_SELINUX = yes;
> +            SECURITY_SELINUX_BOOTPARAM = yes;
> +          };
> +          patch = null;
> +        }
> +      ];
> +      kernelParams = [ "security=selinux" ];

Hi,
The kernel param `security=selinux` is actually deprecated since kernel version 5.1 (from 2019) and should be `lsm=selinux` instead, if we only want to enable selinux as an LSM :)

One simpler way to enable this lsm kernel boot parameter would be to use the 25.05 and onward NixOS option called `security.lsm` to customize it.

Cheers, and thanks for the amazing work
