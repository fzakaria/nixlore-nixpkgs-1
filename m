From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.cntr: use lib.genAttrs
Date: Sat, 07 Jun 2025 12:32:25 +0000
Message-ID: <414733.patch.5d59a9150ca7@nixpkgs.nixlore.dev>
In-Reply-To: <414733@nixpkgs.nixlore.dev>
References: <414733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414733/commits/5d59a9150ca793d2fbcb81f5ec0f2404aacb0988
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cntr.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/cntr.nix b/nixos/tests/cntr.nix
index b7ae93f622ff..33c21dd2252d 100644
--- a/nixos/tests/cntr.nix
+++ b/nixos/tests/cntr.nix
@@ -92,7 +92,4 @@ in
 {
   nixos-container = mkContainersTest;
 }
-// (lib.foldl' (attrs: backend: attrs // { ${backend} = mkOCITest backend; }) { } [
-  "docker"
-  "podman"
-])
+// (lib.genAttrs [ "docker" "podman" ] mkOCITest)
