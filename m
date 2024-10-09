From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] overrideLibcxx: use lib.getVersion to fix evaluation error
Date: Wed, 09 Oct 2024 02:15:20 +0000
Message-ID: <347388.patch.335174082614@nixpkgs.nixlore.dev>
In-Reply-To: <347388@nixpkgs.nixlore.dev>
References: <347388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347388/commits/335174082614ca083bdd59ec8da6f823ae432626
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 029f08d8cf57..82c6084b8a50 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -56,8 +56,8 @@ rec {
     assert stdenv.cc.libcxx != null;
     assert pkgs.stdenv.cc.libcxx != null;
     # only unified libcxx / libcxxabi stdenv's are supported
-    assert lib.versionAtLeast pkgs.stdenv.cc.libcxx.version "12";
-    assert lib.versionAtLeast stdenv.cc.libcxx.version "12";
+    assert lib.versionAtLeast (lib.getVersion pkgs.stdenv.cc.libcxx) "12";
+    assert lib.versionAtLeast (lib.getVersion stdenv.cc.libcxx) "12";
     let
       llvmLibcxxVersion = lib.getVersion llvmLibcxx;
       stdenvLibcxxVersion = lib.getVersion stdenvLibcxx;
