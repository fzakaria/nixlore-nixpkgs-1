From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 17:49:57 +0000
Message-ID: <330917.rc1697354359@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1697091935@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1697091935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1697354359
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

Found it. My bad, I forgot to add isCachy to passthru in my suggested commit that added this bool.
