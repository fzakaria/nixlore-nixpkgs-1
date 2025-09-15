From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: remove Exec=<absolute path> in desktop entries
Date: Mon, 15 Sep 2025 02:11:16 +0000
Message-ID: <308324.c3290237028@nixpkgs.nixlore.dev>
In-Reply-To: <308324@nixpkgs.nixlore.dev>
References: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324#issuecomment-3290237028
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've seen a seemingly valid reason to use store path:
> 
> [nixpkgs/pkgs/applications/misc/redshift/default.nix](https://github.com/NixOS/nixpkgs/blob/58a1abdbae3217ca6b702f03d3b35125d88a2994/pkgs/applications/misc/redshift/default.nix#L80-L92)
> 
> Lines 80 to 92 in [58a1abd](/NixOS/nixpkgs/commit/58a1abdbae3217ca6b702f03d3b35125d88a2994)
> 
>        # the geoclue agent may inspect these paths and expect them to be 
>        # valid without having the correct $PATH set 

I'd actually question why that program needs to inspect desktop files? And if it really needs those programs, can't we wrap it and set its `PATH` (or that of its service)?

(Not to mention geoclue is borderline dead anyway.)
