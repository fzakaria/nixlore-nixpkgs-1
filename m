From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 09:20:46 +0000
Message-ID: <324693.rc1686244559@nixpkgs.nixlore.dev>
In-Reply-To: <324693.rc1686180849@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.rc1686180849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1686244559
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
> @@ -0,0 +1,113 @@
> [...]
> +      title,
> +      description,
> +      type ? "xsa",
> +      hash ? "",
> +      cve ? null,
> +    }:
> +    (fetchpatch {
> +      name = if (cve == null) then "XSA-" + id else builtins.concatStringsSep "+" cve;

What are you talking about? It's an arbitrary string; there are no security concerns here.
