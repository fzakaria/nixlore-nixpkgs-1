From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix build with libxml 2.12 + gcc 13
Date: Sat, 13 Jan 2024 08:10:39 +0000
Message-ID: <280675.rc1451382878@nixpkgs.nixlore.dev>
In-Reply-To: <280675.patch.13a6f4268742@nixpkgs.nixlore.dev>
References: <280675@nixpkgs.nixlore.dev> <280675.patch.13a6f4268742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280675#discussion_r1451382878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/gcc-13.patch b/pkgs/applications/virtualization/virtualbox/gcc-13.patch
> @@ -0,0 +1,35 @@
> [...]
> ++++ b/src/VBox/Additions/common/VBoxGuest/lib/VBoxGuestR3LibRuntimeXF86.cpp
> +@@ -46,6 +46,9 @@
> + #if defined(VBOX_VBGLR3_XFREE86)
> + extern "C" {
> + # define XFree86LOADER
> ++# ifdef RT_GNUC_PREREQ(13,0) /* cmath gets dragged in and the c++/13/cmath header is allergic to -ffreestanding.  */
> ++#  define _GLIBCXX_INCLUDE_NEXT_C_HEADERS
> ++# endif

Is there some reference for this?  It seems rather magical.
