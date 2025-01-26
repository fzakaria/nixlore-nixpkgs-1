From: "volker-schukai" <volker-schukai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache-directory-studio unable to run
Date: Sun, 26 Jan 2025 14:59:24 +0000
Message-ID: <333377.c2614458703@nixpkgs.nixlore.dev>
In-Reply-To: <333377@nixpkgs.nixlore.dev>
References: <333377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333377#issuecomment-2614458703
X-GitHub-Login: volker-schukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same bug, Apache-Directory-Studio no longer starts for me. I use X and i3 (no home-manager).

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713549.035f8c0853c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`

!SESSION 2025-01-26 15:30:10.263 -----------------------------------------------
eclipse.buildId=unknown
java.version=21.0.5
java.vendor=N/A
BootLoader constants: OS=linux, ARCH=x86_64, WS=gtk, NL=de_DE
Framework arguments:  /studio-rcp/resources/icons/linux/studio.xpm
Command-line arguments:  -os linux -ws gtk -arch x86_64 /studio-rcp/resources/icons/linux/studio.xpm

!ENTRY org.eclipse.osgi 4 0 2025-01-26 15:30:10.984
!MESSAGE Anwendungsfehler
!STACK 1
java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
	no swt-pi4-gtk-4940r23 in java.library.path: /nix/store/wqflihshmaarwdcksncblcyminzd8pwg-webkitgtk-2.46.5+abi=4.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	no swt-pi4-gtk in java.library.path: /nix/store/wqflihshmaarwdcksncblcyminzd8pwg-webkitgtk-2.46.5+abi=4.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib

	at org.eclipse.swt.internal.Library.loadLibrary(Library.java:338)
	at org.eclipse.swt.internal.Library.loadLibrary(Library.java:257)
	at org.eclipse.swt.internal.gtk.OS.<clinit>(OS.java:96)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:209)
....
