From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 18:47:42 +0000
Message-ID: <352300.rc1823209567@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823186514@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823186514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823209567
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,116 @@
> [...]
> +    # Kernel should at least be built with the following options
> +    system.requiredKernelConfig = with config.lib.kernelConfig; [
> +      (isYes "SCHED_CLASS_EXT")
> +      (isYes "BPF")
> +      (isYes "BPF_SYSCALL")
> +      (isYes "BPF_JIT")
> +      (isYes "BPF_JIT_DEFAULT_ON")
> +      (isYes "DEBUG_INFO_BTF")

What should do what? The point is that SCHED_CLASS_EXT depends on all of those things already, so if it is enabled, then so must be all of its dependencies.
