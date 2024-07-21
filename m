From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:28:54 +0000
Message-ID: <324693.rc1685815127@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685815127
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,376 @@
> [...]
> -
> -  postPatch = ''
> -    ### Hacks
> +    hardeningDisable = [
> +      "stackprotector"
> +      "fortify"
> +      "pic"
> +    ];

This is kept from the previous commit: https://github.com/NixOS/nixpkgs/blob/585a077fd2b54233843f824f0660599185de1528/pkgs/applications/virtualization/xen/generic.nix#L66

Xen builds just fine without any of them, so maybe they should all be removed?
