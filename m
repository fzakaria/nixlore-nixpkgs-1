From: "andyhhp" <andyhhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:44:36 +0000
Message-ID: <324693.rc1685817387@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685817387
X-GitHub-Login: andyhhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  # Double unlock in x86 guest IRQ handling. (4.16 - 4.19-rc3)
> +  "XSA_458" = xsaPatch {
> +    name = "458";
> +    hash = "sha256-yHI9Sp/7Ed40iIYQ/HOOIULlfzAzL0c0MGqdF+GR+AQ=";
> +  };
> +}

@SigmaSquadron Best to expand "Xen Security Advisory" in a comment ahead of randomly using XSA as a name.  That makes it clear that it's a security fix, and from there it's not hard to work out it's a security fix beyond the base tag you import.  Also linking fully to https://xenbits.xen.org/xsa/advisory-458.html even in a comment will probably help too.
