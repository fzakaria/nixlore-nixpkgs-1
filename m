From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:15:17 +0000
Message-ID: <324693.rc1685813179@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685813179
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,376 @@
> [...]
> +          }."
> +        );
> +      homepage = "https://xenproject.org/";
> +      downloadPage = "https://downloads.xenproject.org/release/xen/${version}/";
> +      changelog = "https://wiki.xenproject.org/wiki/Xen_Project_${branch}_Release_Notes";
> +      license = lib.licenses.gpl2Only;
> +      maintainers = [ lib.maintainers.sigmasquadron ];
> +      mainProgram = "xl";

Because `xl` is the main way to interface with your domains in a dom0. It's the closest thing Xen has to a primary program. Every other binary is meant to be called in a systemd service or through `xl`.
