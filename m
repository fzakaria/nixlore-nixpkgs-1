From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Thu, 03 Jul 2025 16:36:15 +0000
Message-ID: <406638.rc2183230203@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2183207814@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2183207814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2183230203
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -41,6 +150,263 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +          "xlutil"
> +        ];
> +      };
> +    };
> +  };
> +
> +  meta = {
> +    branch = versions.majorMinor finalAttrs.version;

No. It's defined in https://nixos.org/manual/nixpkgs/stable/#var-meta-branch, and is used to let users know that this Xen will only be updated to minor releases inside this branch. (with the obvious exception of `nixos-unstable`, where breaking changes are supposed to happen)
