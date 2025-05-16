From: "herobrauni" <herobrauni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix mount regression
Date: Fri, 16 May 2025 12:03:06 +0000
Message-ID: <405952.c2886528061@nixpkgs.nixlore.dev>
In-Reply-To: <405952@nixpkgs.nixlore.dev>
References: <405952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405952#issuecomment-2886528061
X-GitHub-Login: herobrauni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case anyone was wondering why this is in limbo: this was reported mid-25.05 stabilization staging cycle and would require a mass rebuild of everything, so we'll get it into the cycle after release.
> 
> If this issue affects you, give `k3s.override { util-linux = util-linuxMinimal.overrideAttrs (prev: { patches = prev.patches or [] ++ [./fix-mount-regression.patch]; }); }` a shot. Note that util-linuxMinimal is much faster to compile than util-linux because util-linux transitively depends on util-linuxMinimal.
> 
> If this ends up working for people, we can PR it to k3s instead as a short term fix, which will not cause a mass rebuild. Please let me know if you try it!

Can confirm this fixed it for me.
