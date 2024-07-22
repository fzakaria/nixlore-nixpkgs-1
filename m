From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 08:14:11 +0000
Message-ID: <324693.rc1686151798@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1686151798
X-GitHub-Login: SigmaSquadron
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

> I'm sorry, but I'm not writing anything more complex than that in order to save people two keyboard shortcuts into the browser.

So, I lied, and ended up over-engineering something very nice! The meta.longDescription now includes information about which XSAs this Xen is protected against. This addition is dynamic and will automatically change depending on which version is being built, and what XSA patches are being applied.

One caveat with this change is that multiple patches for one XSA will no longer be supported. If that happens, I'll just comment-out these changes and go back to the original behaviour, as the actual security of this package obviously has priority over fancy descriptions. Until then, we can hope Xen doesn't publish XSAs with multiple patch files, or someone more knowledgeable than me can come in and fix the mess I've made.
