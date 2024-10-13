From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Sun, 13 Oct 2024 13:57:12 +0000
Message-ID: <341429.rc1798354275@nixpkgs.nixlore.dev>
In-Reply-To: <341429.patch.a310df74560e@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev> <341429.patch.a310df74560e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#discussion_r1798354275
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-vmm-xen/package.nix b/pkgs/by-name/qu/qubes-vmm-xen/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      UPSTREAMABLE_PATCHES
> +      QUBES_SPECIFIC_PATCHES
> +      OTHERS
> +    ]
> +  );
> +in
> +
> +buildXenPackage.override

For Qubes, I also add overrideAttrs with installPhase to copy qubes-vmm-stubdom binaries here, any idea on how to perform this operation in a cleaner maner?

Maybe an extra `postInstall` builder argument?
