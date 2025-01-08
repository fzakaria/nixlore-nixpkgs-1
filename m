From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitMinimal: disable osxkeychainSupport
Date: Wed, 08 Jan 2025 04:18:34 +0000
Message-ID: <372028.patch.872d6618268e@nixpkgs.nixlore.dev>
In-Reply-To: <372028@nixpkgs.nixlore.dev>
References: <372028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372028/commits/872d6618268e3880da037f9d7dbb6b19e2a78106
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have no need in builds (as it should be irrelevant in the
sandbox). While it likely has a minimal effect on closure size, it
should reduce the probability of mass rebuilds by reducing the scope of
gitMinimal.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abec87a7de8b..b54c848f0d63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1156,6 +1156,7 @@ with pkgs;
 
   gitMinimal = git.override {
     withManual = false;
+    osxkeychainSupport = false;
     pythonSupport = false;
     perlSupport = false;
     withpcre2 = false;
