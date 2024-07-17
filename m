From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] botan3: 3.4.0 -> 3.5.0
Date: Wed, 17 Jul 2024 09:04:37 +0000
Message-ID: <327865.patch.04d2e0d5d540@nixpkgs.nixlore.dev>
In-Reply-To: <327865@nixpkgs.nixlore.dev>
References: <327865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327865/commits/04d2e0d5d54027d79a5a9f5dd1533ceec8ad61c7
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://botan.randombit.net/news.html#version-3-5-0-2024-07-08

CVEs fixed:
- CVE-2024-34702: Fix a DoS caused by excessive name constraints. (GH #4186)
- CVE-2024-39312: Fix a name constraint processing error, where if permitted
  and excluded rules both applied to a certificate, only the permitted rules would be checked.

Notable changes:
- Add support for LMS hash based signatures
- Performance optimizations for XTS and ECC (started)

Signed-off-by: Markus Theil <theil.markus@gmail.com>
(cherry picked from commit a54456637b96bfa7cd2d3ca837c67bdc0c913b51)
---
 pkgs/development/libraries/botan/3.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/3.0.nix b/pkgs/development/libraries/botan/3.0.nix
index d3cd0ece00df..0cffb67104c6 100644
--- a/pkgs/development/libraries/botan/3.0.nix
+++ b/pkgs/development/libraries/botan/3.0.nix
@@ -1,9 +1,9 @@
 { callPackage, stdenv, lib, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  baseVersion = "3.4";
+  baseVersion = "3.5";
   revision = "0";
-  hash = "sha256-cYQ6/MCixYX48z+jBPC1iuS5xdgwb4lGZ7N0YEQndVc=";
+  hash = "sha256-Z+ja4cokaNkN5OYByH1fMf9JKzjoq4vL0C3fcQTtip8=";
   # this patch fixes build errors on MacOS with SDK 10.12, recheck to remove this again
   extraPatches = lib.optionals stdenv.hostPlatform.isDarwin [ ./botan3-macos.patch ];
 })
