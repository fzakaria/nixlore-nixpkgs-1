From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-vm-tools: Fix PAM
Date: Tue, 17 Dec 2024 09:44:49 +0000
Message-ID: <365854.patch.64dd5e5b5475@nixpkgs.nixlore.dev>
In-Reply-To: <365854@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854/commits/64dd5e5b54759cb0fd98d0c67dc59791726e0a15
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-vm-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index ac340b7a87c5..f868044947aa 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -129,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-fuse=fuse3"
   ] ++ lib.optional (!withX) "--without-x";
 
+  NIX_LDFLAGS = "-L${pam}/lib -lpam";
+
   enableParallelBuilding = true;
 
   preConfigure = ''
