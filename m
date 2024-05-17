From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] sonic-server: re-enable most tests
Date: Fri, 17 May 2024 18:52:36 +0000
Message-ID: <312505.patch.c3feefce3ae3@nixpkgs.nixlore.dev>
In-Reply-To: <312505@nixpkgs.nixlore.dev>
References: <312505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312505/commits/c3feefce3ae35359ff145d6f120bda132c996b06
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sonic-server/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
index cbe8b431fa93..9b825be66931 100644
--- a/pkgs/servers/search/sonic-server/default.nix
+++ b/pkgs/servers/search/sonic-server/default.nix
@@ -21,8 +21,15 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-9XSRb5RB82L72RzRWPJ45AJahkRnLwAL7lI2QFqbeko=";
 
-  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  doCheck = false;
+  checkFlags = [
+    "--skip=store::fst::tests::it_acquires_graph"
+    "--skip=store::fst::tests::it_janitors_graph"
+    "--skip=store::fst::tests::it_proceeds_primitives"
+    "--skip=store::kv::tests::it_acquires_database"
+    "--skip=store::kv::tests::it_janitors_database"
+    "--skip=store::kv::tests::it_proceeds_actions"
+    "--skip=store::kv::tests::it_proceeds_primitives"
+  ];
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
