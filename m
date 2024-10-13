From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/systems/architecures: Add generic inferiors for x86-64 AMD
Date: Sun, 13 Oct 2024 11:04:26 +0000
Message-ID: <348237.patch.0c2aebdadbd0@nixpkgs.nixlore.dev>
In-Reply-To: <348237@nixpkgs.nixlore.dev>
References: <348237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348237/commits/0c2aebdadbd0f8f715194b008b778a1e60d34f41
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index 119b99df1bed..615e5f6af56f 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -390,13 +390,13 @@ rec {
       sierraforest = [ "alderlake" ] ++ inferiors.alderlake;
 
       # x86_64 AMD
-      # TODO: fill this (need testing)
-      btver1 = [ ];
-      btver2 = [ ];
-      bdver1 = [ ];
-      bdver2 = [ ];
-      bdver3 = [ ];
-      bdver4 = [ ];
+      # TODO: fill in specific CPU architecture inferiors
+      btver1 = [ "x86-64" ];
+      btver2 = [ "x86-64-v2" ] ++ inferiors.x86-64-v2;
+      bdver1 = [ "x86-64-v2" ] ++ inferiors.x86-64-v2;
+      bdver2 = [ "x86-64-v2" ] ++ inferiors.x86-64-v2;
+      bdver3 = [ "x86-64-v2" ] ++ inferiors.x86-64-v2;
+      bdver4 = [ "x86-64-v3" ] ++ inferiors.x86-64-v3;
       # Regarding `skylake` as inferior of `znver1`, there are reports of
       # successful usage by Gentoo users and Phoronix benchmarking of different
       # `-march` targets.
