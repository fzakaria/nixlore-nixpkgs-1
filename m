From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable options needed to use sched-ext schedulers
Date: Mon, 28 Oct 2024 20:42:34 +0000
Message-ID: <351977.rc1819735360@nixpkgs.nixlore.dev>
In-Reply-To: <351977.rc1819733518@nixpkgs.nixlore.dev>
References: <351977@nixpkgs.nixlore.dev> <351977.rc1819733518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351977#discussion_r1819735360
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -224,6 +224,17 @@ let
> [...]
> +    # All of these need to be enabled to support sched-ext
> +    sched-ext = {
> +      BPF = whenAtLeast "6.12" yes;
> +      BPF_SYSCALL = yes;
> +      SCHED_CLASS_EXT = whenAtLeast "6.12" yes;
> +      BPF_JIT            = whenPlatformHasEBPFJit yes;
> +      BPF_JIT_ALWAYS_ON  = whenPlatformHasEBPFJit (whenAtLeast "6.12" yes); # whenPlatformHasEBPFJit yes; # see https://github.com/NixOS/nixpkgs/issues/79304
> +      BPF_JIT_DEFAULT_ON = whenPlatformHasEBPFJit yes;

I moved the option around, so it better represents which ones are required by sched-ext. (not sure if that was a good idea)
