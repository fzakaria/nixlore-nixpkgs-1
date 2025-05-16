From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: 0.90.4 -> 0.94.1
Date: Fri, 16 May 2025 18:35:44 +0000
Message-ID: <399271.rc2093517324@nixpkgs.nixlore.dev>
In-Reply-To: <399271.rc2047792961@nixpkgs.nixlore.dev>
References: <399271@nixpkgs.nixlore.dev> <399271.rc2047792961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399271#discussion_r2093517324
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
> @@ -60,18 +72,18 @@ python3.pkgs.buildPythonApplication rec {
>      # For extra widgets support.

I tried running catalog generator with libpanel and libspelling but it crashed, maybe it requires some extra flags:

```ShellSession
$ nix-shell -I nixpkgs=$HOME/Projects/nixpkgs -p gobject-introspection -p libspelling -p cambalache --run 'cmb-catalog-gen --gir $(nix-build -A libspelling.dev)/share/gir-1.0/Spelling-1.gir --out foo --target-gtk4'
Loading Spelling 1
**
ERROR:../lib/spelling-text-buffer-adapter.c:575:spelling_text_buffer_adapter_set_buffer: assertion failed: (GTK_SOURCE_IS_BUFFER (buffer))
Bail out! ERROR:../lib/spelling-text-buffer-adapter.c:575:spelling_text_buffer_adapter_set_buffer: assertion failed: (GTK_SOURCE_IS_BUFFER (buffer))
/tmp/nix-shell-2280616-0/rc: line 3: 2280656 Aborted                 (core dumped) cmb-catalog-gen --gir $(nix-build -A libspelling.dev)/share/gir-1.0/Spelling-1.gir --out foo --target-gtk4

$ nix-shell -I nixpkgs=$HOME/Projects/nixpkgs -p gobject-introspection -p libpanel -p cambalache --run 'cmb-catalog-gen --gir $(nix-build -A libpanel.dev)/share/gir-1.0/Panel-1.gir --out foo --target-gtk4'
Loading Panel 1

(process:2280776): GLib-GIO-CRITICAL **: 20:33:38.500: g_settings_new_with_backend_and_path: assertion 'schema_id != NULL' failed

(process:2280776): libpanel-ERROR **: 20:33:38.506: You must set PanelSettings :schema-id, :schema-id-prefix, and :path-prefix during construction
/tmp/nix-shell-2280741-0/rc: line 3: 2280776 Trace/breakpoint trap   (core dumped) cmb-catalog-gen --gir $(nix-build -A libpanel.dev)/share/gir-1.0/Panel-1.gir --out foo --target-gtk4
```

Though the utility at least it does appear to be properly wrapped.
