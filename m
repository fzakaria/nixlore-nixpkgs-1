From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: allow assigning other vsock number ranges
Date: Sat, 10 May 2025 08:31:19 +0000
Message-ID: <405508.rc2083030066@nixpkgs.nixlore.dev>
In-Reply-To: <405508.rc2082235380@nixpkgs.nixlore.dev>
References: <405508@nixpkgs.nixlore.dev> <405508.rc2082235380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405508#discussion_r2083030066
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -89,6 +89,21 @@ in
>  
>      sshBackdoor = {
>        enable = mkEnableOption "vsock-based ssh backdoor for the VM";
> +      vsockOffset = mkOption {

This is a different level: the definition in nodes.nix is for the module-system options on driver-level, this is at NixOS machine-config level.

That said, I don't see why this is necessary anymore. I'll simplify this.
