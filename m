From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 18:11:44 +0000
Message-ID: <330917.rc1697380416@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1697091935@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1697091935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1697380416
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -401,7 +413,7 @@ in {
>  
>      lkrg = callPackage ../os-specific/linux/lkrg {};
>  
> -    v4l2loopback = callPackage ../os-specific/linux/v4l2loopback { };
> +    v4l2loopback = if !isCachyMain then callPackage ../os-specific/linux/v4l2loopback { } else null;

I also think `isCachyMain` is unnecessary and it might cause some problems in the future.

What matters with modules is the compatibility with kernel versions, not if the kernel is LTS or not. The next LTS kernel will have much more in common with the previous mainline release than with the previous LTS release. The checks for the LTS variant might not make much sense at that point, but version checks would stay relevant. 

For example, if some module was incompatible with the previous LTS but was compatible with the previous mainline, why would we assume that it's suddenly broken because the new kernel is a LTS? 

If the previous LTS kernel needed some extra module, but it was irrelevant for the previous mainline because it was simply upstreamed, why would the next LTS suddenly need it? Situations like this would make maintenance a bit annoying because we'd have to go over uses of `isCachyMain` and make sure they're still relevant. Simple `versionAtLeast` checks would make more sense and require less maintenance effort.
