From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 00:25:51 +0000
Message-ID: <345192.rc1779823381@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1779814587@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1779814587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1779823381
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34021,10 +34021,18 @@ with pkgs;
> [...]
>  
> -  xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
> -
> -  xen = xenPackages.xen_4_19;
> -  xen-slim = xenPackages.xen_4_19-slim;
> +  buildXenPackage = callPackage ../build-support/xen { };
> +
> +  inherit (callPackages ../by-name/xe/xen { })

Waiting for nixpkgs-review on https://github.com/CertainLach/nixpkgs/commit/183eae6d051258b85257d45dfde415266b607451
