From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Sat, 01 Mar 2025 13:06:09 +0000
Message-ID: <384588.rc1976404952@nixpkgs.nixlore.dev>
In-Reply-To: <384588.rc1966861937@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.rc1966861937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1976404952
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -43,7 +43,7 @@ let
>    );
>  
>    forceRust = features.rust or false;
> -  kernelSupportsRust = lib.versionAtLeast version "6.7";
> +  kernelSupportsRust = lib.versionAtLeast version "6.7" && !stdenv.hostPlatform.isi686;

> I think we haven't been very precise here until now, and that's why it's unclear now. Probably the RISC-V condition should be part of kernelSupportsRust, and rustAvailable should be strictly whether a rust compiler is available (i.e. just the platformMatch stuff).

After looking at https://github.com/NixOS/nixpkgs/commit/d3e6c8fc751a9be31e0f68400c835ac1534aaabb I think the difference is that essentially `rustAvailable = false` can be overriden whereas `kernelSupportsRust` cannot (since it doesn't make sense to build with Rust on <6.7 since there's no Rust to build ;-) ).

The naming I chose in this commit is rather poor though, since it doesn't reflect that very well.

But that makes me wonder: do we even want to let `features.rust` override `rustAvailable` even if the build platform has no rustc that can compile to the host platform?
