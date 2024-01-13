From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix build with libxml 2.12 + gcc 13
Date: Sat, 13 Jan 2024 08:12:15 +0000
Message-ID: <280675.rc1451383239@nixpkgs.nixlore.dev>
In-Reply-To: <280675.rc1451382878@nixpkgs.nixlore.dev>
References: <280675@nixpkgs.nixlore.dev> <280675.rc1451382878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280675#discussion_r1451383239
X-GitHub-Login: K900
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

Yeah, I just copied it from upstream: https://www.virtualbox.org/browser/vbox/trunk/src/VBox/Additions/common/VBoxGuest/lib/VBoxGuestR3LibRuntimeXF86.cpp?rev=99876#L49
