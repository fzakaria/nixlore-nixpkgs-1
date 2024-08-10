From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] psudohash: unstable-2023-05-15 -> 1.0.2
Date: Sat, 10 Aug 2024 06:48:02 +0000
Message-ID: <333622.patch.44342de07157@nixpkgs.nixlore.dev>
In-Reply-To: <333622@nixpkgs.nixlore.dev>
References: <333622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333622/commits/44342de07157f510793941c5c7cc93ec159c5f94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/t3l3machus/psudohash/releases/tag/v1.0.2
---
 pkgs/tools/security/psudohash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/psudohash/default.nix b/pkgs/tools/security/psudohash/default.nix
index 7a42d1900db3..4b1ad9aa5c36 100644
--- a/pkgs/tools/security/psudohash/default.nix
+++ b/pkgs/tools/security/psudohash/default.nix
@@ -6,13 +6,12 @@
 
 stdenv.mkDerivation rec {
   pname = "psudohash";
-  version = "unstable-2023-05-15";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "t3l3machus";
     repo = "psudohash";
-    # https://github.com/t3l3machus/psudohash/issues/8
-    rev = "2d586dec8b5836546ae54b924eb59952a7ee393c";
+    rev = "refs/tags/v${version}";
     hash = "sha256-l/Rp9405Wf6vh85PFrRTtTLJE7GPODowseNqEw42J18=";
   };
 
@@ -36,6 +35,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Password list generator for orchestrating brute force attacks and cracking hashes";
     homepage = "https://github.com/t3l3machus/psudohash";
+    changelog = "https://github.com/t3l3machus/psudohash/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ exploitoverload ];
     mainProgram = "psudohash";
