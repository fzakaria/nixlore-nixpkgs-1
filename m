From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Thu, 23 May 2024 21:12:23 +0000
Message-ID: <312056.rc1612311850@nixpkgs.nixlore.dev>
In-Reply-To: <312056.patch.0b5e99486f9f@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev> <312056.patch.0b5e99486f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#discussion_r1612311850
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -34,14 +42,373 @@ in
> [...]
> +          "kernel.kptr_restrict" = mkOption {
> +            type = types.nullOr highestValueType;
> +            description = "Restrict access to kernel pointers.";
> +            # Hide kernel pointers to make it harder to exploit kernel vulnerabilities
> +            default = 2;
> +          };
> +
> +          "kernel.modules_disabled" = mkOption {

How different is this from [`security.lockKernelModules`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/lock-kernel-modules.nix)?
