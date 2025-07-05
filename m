From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sat, 05 Jul 2025 21:48:20 +0000
Message-ID: <406638.rc2187771192@nixpkgs.nixlore.dev>
In-Reply-To: <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2187771192
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -1,13 +1,199 @@
> [...]
> +      "LINUX_BACKEND_MODULES"
> +      "XENSTORED"
> +      "XEN_LOG_DIR"
> +      "XEN_RUN_DIR"
> +      "XEN_SCRIPT_DIR"
> +      "qemu_xen_path"
> +      "qemu_xen_systemd"
> +      "sbindir"

All of these show up in the patch file but should not trigger an error from replaceVars: that's why they're mapped to `null`.
