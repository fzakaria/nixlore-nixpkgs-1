From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 20 Jun 2025 08:42:27 +0000
Message-ID: <418140.c2990301845@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-2990301845
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello from deb889e5f25a0505356bc4ad1f2258b5079060e9, where I had to chase down various tarballs and `nix-store --add-fixed` them. Yes, this manpage formatting error happened all the way back in 2007, after @edolstra fixed that manpage impurity in OpenSSH 4.7p1. It wasn't visible in `ssh-keygen`, but `./result-2/bin/man ./result/share/man/man1/ssh.1` shows it:

![Image](https://github.com/user-attachments/assets/9201d050-3a83-4c9c-bcb4-2c356ff6a154)

![Image](https://github.com/user-attachments/assets/38ed5dba-9ff0-4a74-aab4-ae12f925977f)

Here's the patch I used to compile:

```patch
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 12e1594fdfbc..5c57788fa635 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -17,13 +17,14 @@ stdenv.mkDerivation {
   ];
 
   configureFlags = "
-    --with-mantype=man
+    --with-mantype=doc
     ${if pamSupport then "--with-pam" else ""}
   ";
 
   preConfigure = "
     configureFlags=\"$configureFlags --with-privsep-path=$out/empty\"
     ensureDir $out/empty
+    sed -i s/4711/0711/g Makefile.in
   ";
 
   postInstall = "
```

Congratulations to @Jayman2000 and @justinkb for noticing a nearly 18 year old bug. I'll bet this is one of the longest standing packaging bugs ever in nixpkgs.

Aside: Pretty amazing that I was able to bootstrap nixpkgs from 2007 with a modern version of Nix, all the way up to OpenSSH and man-db, after finding mirrors that were not broken. The only patch I had to make was removing a stray setuid bit on ssh-keysign installation, which is not allowed without root on newer kernels.
