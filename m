From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Fri, 26 Jul 2024 09:19:03 +0000
Message-ID: <324693.rc1692762037@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1692762037
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,376 @@
> [...]
> -
> -  EFI_LD = "${efiBinutils}/bin/ld";
> -  EFI_VENDOR = "nixos";
> -
> -  # TODO: Flask needs more testing before enabling it by default.
> -  #makeFlags = [ "XSM_ENABLE=y" "FLASK_ENABLE=y" "PREFIX=$(out)" "CONFIG_DIR=/etc" "XEN_EXTFILES_URL=\\$(XEN_ROOT)/xen_ext_files" ];
> -  makeFlags = [ "PREFIX=$(out) CONFIG_DIR=/etc" "XEN_SCRIPT_DIR=/etc/xen/scripts" ]
> -           ++ (config.makeFlags or []);

So, I ended up just hiding it behind a `withFlask` flag. We can enable and configure it when Flask becomes security-supported.
