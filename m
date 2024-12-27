From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reiser4progs: mark as broken
Date: Fri, 27 Dec 2024 02:56:48 +0000
Message-ID: <368474.patch.a3464a420c5f@nixpkgs.nixlore.dev>
In-Reply-To: <368474@nixpkgs.nixlore.dev>
References: <368474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368474/commits/a3464a420c5fe6694f7c16f8c3206ce2a97d86fb
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reiser4progs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/reiser4progs/package.nix b/pkgs/by-name/re/reiser4progs/package.nix
index 51bef2c7db74..da46037d21be 100644
--- a/pkgs/by-name/re/reiser4progs/package.nix
+++ b/pkgs/by-name/re/reiser4progs/package.nix
@@ -38,5 +38,11 @@ stdenv.mkDerivation rec {
     description = "Reiser4 utilities";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
+
+    # error: initialization of
+    # 'int (*)(uint64_t *, uint64_t,  uint32_t,  int,  int)' {aka 'int (*)(long unsigned int *, long unsigned int,  unsigned int,  int,  int)'}
+    # from incompatible pointer type
+    # 'int (*)(uint64_t *, uint32_t,  uint64_t,  int,  int)' {aka 'int (*)(long unsigned int *, unsigned int,  long unsigned int,  int,  int)'}
+    broken = true;
   };
 }
