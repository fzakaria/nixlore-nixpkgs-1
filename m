From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sun, 06 Jul 2025 03:30:58 +0000
Message-ID: <406638.rc2187943924@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2187771192@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2187771192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2187943924
X-GitHub-Login: SigmaSquadron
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

I'm not sure what's actionable here? `replaceVars` will fail if those are not mapped to `null`.

```
0002-scripts-external-executable-calls.patch> The following look like unsubstituted Nix identifiers that remain in /nix/store/w5mgkyg1m9j8vfq05bnc9vgzd8mckdyr-0002-scripts-external-executable-calls.patch:
0002-scripts-external-executable-calls.patch> @XEN_SCRIPT_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_LEAF_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_LEAF_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_LEAF_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_LEAF_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_LEAF_DIR@
0002-scripts-external-executable-calls.patch> @LIBEXEC_BIN@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @qemu_xen_systemd@
0002-scripts-external-executable-calls.patch> @XEN_LOG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_DIR@
0002-scripts-external-executable-calls.patch> @CONFIG_LEAF_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @XEN_RUN_DIR@
0002-scripts-external-executable-calls.patch> @sbindir@
0002-scripts-external-executable-calls.patch> @LIBEXEC_BIN@
0002-scripts-external-executable-calls.patch> @LIBEXEC_BIN@
0002-scripts-external-executable-calls.patch> @XEN_SCRIPT_DIR@
0002-scripts-external-executable-calls.patch> Use the more precise `substitute` function if this check is in error.

```

I did manage to remove some of them by reducing the patch context to two lines.
