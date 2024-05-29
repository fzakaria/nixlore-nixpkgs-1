From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-keyring: support cross compilation
Date: Wed, 29 May 2024 09:09:21 +0000
Message-ID: <311773.r2084800154@nixpkgs.nixlore.dev>
In-Reply-To: <311773@nixpkgs.nixlore.dev>
References: <311773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311773#pullrequestreview-2084800154
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I compared the outputs of normal build with and without `autoreconfHook` with diffoscope and diffed the build logs but there do not appear to be any significant differences.

```diff
---gk-sans-arh.log
+++gk-avec-arh.log
@@ -118,7 +272,8 @@
 checking for pid_t... yes
 checking return type of signal handlers... void
 checking for size_t... yes
-checking for uid_t in sys/types.h... yes
+checking for uid_t... yes
+checking for gid_t... yes
 checking for glib-2.0 >= 2.44.0... yes
 checking for gmodule-no-export-2.0... yes
 checking for glib-2.0 gobject-2.0... yes
@@ -131,6 +286,7 @@
 checking for ld used by gcc... ld -m elf_x86_64
 checking if the linker (ld -m elf_x86_64) is GNU ld... yes
 checking for shared library run path origin... done
+checking for egrep -e... (cached) /nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/bin/grep -E
 checking for CFPreferencesCopyAppValue... no
 checking for CFLocaleCopyCurrent... no
 checking for GNU gettext in libc... yes
```

With the xz debacle we might be a bit wary of using pre-generated files but `autoreconfHook` does not really make us safe anyway.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
