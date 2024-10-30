From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 18:51:57 +0000
Message-ID: <352300.rc1823214961@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823186514@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823186514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823214961
X-GitHub-Login: JohnRTitor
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

I thought you wanted me to only keep the dependencies. So I removed the rest.

Anyways, I see how it is. But keeping dependencies in assertion wouldn't hurt, right?
