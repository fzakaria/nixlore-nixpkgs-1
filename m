From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] edk2: fix hash
Date: Sun, 07 Jul 2024 14:01:21 +0000
Message-ID: <325267.patch.2e199ac8a8cb@nixpkgs.nixlore.dev>
In-Reply-To: <325267@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267/commits/2e199ac8a8cb4a459fa2062173efbf8ef2484039
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes regression:
- https://github.com/NixOS/nixpkgs/pull/321143#issuecomment-2212458679
- https://github.com/NixOS/nixpkgs/pull/325059#issuecomment-2212454476
---
 pkgs/by-name/ed/edk2/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index a28108f985f9..9c7acccd4c05 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -51,7 +51,9 @@ edk2 = stdenv.mkDerivation {
     repo = "edk2";
     rev = "edk2-stable${edk2.version}";
     fetchSubmodules = true;
-    hash = "sha256-7vNodHocwqQiO0ZXtqo8lEOFyt8JkFHcAathEhrKWE0=";
+    # Note: Hash changes whenever OpenSSL package is upgraded,
+    #       whenever upgrading edk2 check for concurrent OpenSSL upgrades
+    hash = "sha256-4JDeA4QBa/FYqgHi5l6FT9EdcTtFvIbKzO+ywT1BsC8=";
 
     # We don't want EDK2 to keep track of OpenSSL,
     # they're frankly bad at it.
