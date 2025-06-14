From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.git: 2.94.0-pre-20250516_a7634f87aac5 -> 2.94.0-pre-20250530_3815dd5e64fc
Date: Sat, 14 Jun 2025 11:33:31 +0000
Message-ID: <412637.rc2146828881@nixpkgs.nixlore.dev>
In-Reply-To: <412637.patch.51374eaa1cc0@nixpkgs.nixlore.dev>
References: <412637@nixpkgs.nixlore.dev> <412637.patch.51374eaa1cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412637#discussion_r2146828881
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -224,13 +224,17 @@ in
> [...]
> +          CPUSchedulingPolicy = cfg.daemonCPUSchedPolicy;
> +          IOSchedulingClass = cfg.daemonIOSchedClass;
> +          IOSchedulingPriority = cfg.daemonIOSchedPriority;
> +          LimitNOFILE = 1048576;
> +          Delegate = "yes";
> +        }
> +        // lib.optionalAttrs (nixPackage.pname == "lix" && lib.versionAtLeast nixPackage.version "2.94") {
> +          DelegateSubgroup = "supervisor";

IMHO, this change can be applied to Nix or anything without any problem, including if Nix uses the cgroups feature.

cc @r-vdp
