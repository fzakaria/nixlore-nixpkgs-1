From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] nixos-options: don't use references for string_views
Date: Wed, 13 Nov 2024 20:35:37 +0000
Message-ID: <355748.patch.b7ea84f90078@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/b7ea84f90078a065b5072434aa044caff0b17a42
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc | 2 +-
 pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc
index 15a411258b93..e00418eb99e0 100644
--- a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc
+++ b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc
@@ -8,7 +8,7 @@
 
 // NOLINTBEGIN
 // From nix/src/nix/repl.cc
-bool isVarName(const std::string_view & s)
+bool isVarName(std::string_view s)
 {
     if (s.size() == 0) return false;
     if (nix::isReservedKeyword(s)) return false;
diff --git a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh
index 20a1f4b5817e..e26e57b0ea5c 100644
--- a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh
+++ b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh
@@ -2,4 +2,4 @@
 
 #include <string_view>
 
-bool isVarName(const std::string_view & s);
+bool isVarName(std::string_view s);
