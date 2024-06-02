From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] grype: unbreak build (#315281)
Date: Sun, 02 Jun 2024 01:28:31 +0000
Message-ID: <316551.patch.e0fa66fd9566@nixpkgs.nixlore.dev>
In-Reply-To: <316551@nixpkgs.nixlore.dev>
References: <316551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316551/commits/e0fa66fd9566809a8d7f26c0d6a2cd54f8d44e67
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d97550a5562a5ff714679337e6650f1d0db19d9)

Co-authored-by: sveitser <sveitser@gmail.com>
---
 pkgs/by-name/gr/grype/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index 25cf7d472839..2394ba246572 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -93,6 +93,11 @@ buildGoModule rec {
     substituteInPlace grype/presenter/sarif/presenter_test.go \
       --replace-fail "Test_SarifIsValid" "SkipTest_SarifIsValid"
 
+    # May fail on NixOS, probably due bug in how syft handles tmpfs.
+    # See https://github.com/anchore/grype/issues/1822
+    substituteInPlace grype/distro/distro_test.go \
+      --replace-fail "Test_NewDistroFromRelease_Coverage" "SkipTest_NewDistroFromRelease_Coverage"
+
     # segfault
     rm grype/db/v5/namespace/cpe/namespace_test.go
   '';
