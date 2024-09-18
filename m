From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Wed, 18 Sep 2024 08:52:48 +0000
Message-ID: <341429.rc1764659751@nixpkgs.nixlore.dev>
In-Reply-To: <341429@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#discussion_r1764659751
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-vmm-xen/default.nix b/pkgs/applications/qubes/qubes-vmm-xen/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +        This is effectively a `xen-slim` build. Use with `qemu_qubes`.
> +      '';
> +      homepage = "https://qubes-os.org";
> +      downloadPage = "https://github.com/QubesOS/qubes-vmm-xen";
> +      license = xen.meta.license;
> +      mainProgram = "xl";
> +      platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;
> +      maintainers = with lib.maintainers; [ sigmasquadron ];

```suggestion
      maintainers = with lib.maintainers; [ lach sigmasquadron ];
```

I'm interested in maintaining qubes packages, including xen
