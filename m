From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.31 -> 1.5.32
Date: Sat, 19 Apr 2025 11:06:57 +0000
Message-ID: <399949.rc2051454382@nixpkgs.nixlore.dev>
In-Reply-To: <399949@nixpkgs.nixlore.dev>
References: <399949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399949#discussion_r2051454382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/dont-build-input-method-unstable-v1.patch b/pkgs/tools/inputmethods/ibus/dont-build-input-method-unstable-v1.patch
> @@ -0,0 +1,19 @@
> [...]
> +@@ -80,11 +80,11 @@
> + # for multiple protocols.
> + wayland_text_protocoldir = $(WAYLAND_PRTCLS_DIR)/$(WAYLAND_TEXT_PRTCL_SUBDIR)
> +
> +-input-method-unstable-v1-client-protocol.h: $(wayland_protocoldir)/input-method-unstable-v1.xml
> +-	$(AM_V_GEN)$(wayland_scanner) client-header $< $@
> ++input-method-unstable-v1-client-protocol.h:
> ++	touch $@

This is weird.  Looking into why the variable is not set.

The following invocation should set it:

https://github.com/ibus/ibus/blob/d0ad4e6e519439f034d08fd6531403027bd7fbde/configure.ac#L384
https://gitlab.freedesktop.org/wayland/wayland/-/blob/6137c8c21383d7ebb92cf3331be56ca0aecccd5d/wayland-scanner.m4#L12

Maybe the m4 file is not included but I am not really familiar with Autotools.
