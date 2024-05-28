From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Tue, 28 May 2024 14:15:30 +0000
Message-ID: <312056.rc1617326285@nixpkgs.nixlore.dev>
In-Reply-To: <312056.rc1612311850@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev> <312056.rc1612311850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#discussion_r1617326285
X-GitHub-Login: Pandapip1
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

It's not different. `security.lockKernelModules` just does it in a weird roundabout way. If this PR is merged, it probably makes sense to deprecate that old option.
