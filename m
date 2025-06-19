From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 11:51:51 +0000
Message-ID: <417475.rc2156824388@nixpkgs.nixlore.dev>
In-Reply-To: <417475.patch.9c02b9b52cf3@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.patch.9c02b9b52cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2156824388
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf-extended/include-paths.patch b/pkgs/by-name/aw/awf-extended/include-paths.patch
> @@ -0,0 +1,38 @@
> [...]
> + bin_PROGRAMS += awf-gtk@GTK2_SUFFIX@
> + awf_gtk@GTK2_SUFFIX@_SOURCES = awf-gtk2.c
> +-awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-unix-print-2.0
> ++awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk2@/include/gtk-unix-print-2.0
> + awf_gtk@GTK2_SUFFIX@_LDADD = $(GTK2_LIBS) $(LIBNOTIFY_LIBS)
> +-endif
> +\ No newline at end of file
> +++endif

This breaks the patch, because `+endif` isn't valid in automake.

```suggestion
```
