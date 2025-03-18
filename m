From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad: build occt with rapidjson enabled
Date: Tue, 18 Mar 2025 11:01:14 +0000
Message-ID: <390929.patch.00aea2cbd8a7@nixpkgs.nixlore.dev>
In-Reply-To: <390929@nixpkgs.nixlore.dev>
References: <390929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390929/commits/00aea2cbd8a7daed4712c73722aca8538c697144
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/base.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index d22d774e80f1..3cba9157a60a 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -69,7 +69,9 @@ assert lib.assertMsg (
 assert testing -> !stable -> throw "testing implies stable and cannot be used with stable = false";
 
 let
-  opencascade-occt = opencascade-occt_7_6;
+  opencascade-occt = opencascade-occt_7_6.override {
+    withRapidJSON = true;
+  };
   inherit (lib) optional optionals optionalString;
 in
 stdenv.mkDerivation rec {
