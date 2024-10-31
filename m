From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Thu, 31 Oct 2024 12:47:48 +0000
Message-ID: <352300.rc1824398880@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1822821568@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1822821568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1824398880
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -27,6 +27,9 @@
>    This also allows configuring runtime settings of AMDVLK and enabling experimental features.
>  - The `moonlight-qt` package ([Moonlight game streaming](https://moonlight-stream.org/)) now has HDR support on Linux systems.
>  
> +- [Sched-ext](https://github.com/sched-ext/scx), a Linux kernel feature to run schedulers in userspace, is now available [services.scx](options.html#opt-services.scx.enable).

> I'd rather hold this off until kernel 6.12 is stable, at least.

Won't this hard fail on kernels that are not supported though?

I don't think holding this would contribute to its testing/stability. Letting it run on nixos-unstable will attract more bug reports if something is wrong. And once something is merged/approved on upstream kernel, there is little to no chance that it will be reverted.
