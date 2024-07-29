From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aide: fix default DB/config location
Date: Mon, 29 Jul 2024 16:29:02 +0000
Message-ID: <330891.patch.146ee44c702c@nixpkgs.nixlore.dev>
In-Reply-To: <330891@nixpkgs.nixlore.dev>
References: <330891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330891/commits/146ee44c702cba19ef1023d0b36c7c9627d80142
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without specifying otherwise, aide will look in $out/etc for its
configuration file and database. Since this is immutable, changing it to
/etc allows it to be usable.
---
 pkgs/tools/security/aide/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/aide/default.nix b/pkgs/tools/security/aide/default.nix
index a0cbd7da0f96..a2b5d31c8538 100644
--- a/pkgs/tools/security/aide/default.nix
+++ b/pkgs/tools/security/aide/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     "--with-posix-acl"
     "--with-selinux"
     "--with-xattr"
+    "--sysconfdir=/etc"
     ];
 
   meta = with lib; {
