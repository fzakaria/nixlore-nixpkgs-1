From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] nixos-option: enable bugprone lints
Date: Wed, 13 Nov 2024 20:35:28 +0000
Message-ID: <355748.patch.01580b19ae9a@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/01580b19ae9ae74688c499350922eda42fea7e3e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/.clang-tidy | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nixos-option/.clang-tidy b/pkgs/tools/nix/nixos-option/.clang-tidy
index bccf7072bccd..b66579e5c0bc 100644
--- a/pkgs/tools/nix/nixos-option/.clang-tidy
+++ b/pkgs/tools/nix/nixos-option/.clang-tidy
@@ -1,8 +1,10 @@
 Checks:
 - -*
 - misc-include-cleaner
+- bugprone-*
+# don't find them too problematic
+- -bugprone-easily-swappable-parameters
 # TODO
-#  - bugprone-*
 #  - performance-*
 #  - modernize-*
 #  - readability-*
