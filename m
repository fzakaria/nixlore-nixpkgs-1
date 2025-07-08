From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.mediatomb: handleTest -> runTest
Date: Tue, 08 Jul 2025 16:31:53 +0000
Message-ID: <423529.patch.6ed33c73a46a@nixpkgs.nixlore.dev>
In-Reply-To: <423529@nixpkgs.nixlore.dev>
References: <423529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423529/commits/6ed33c73a46aaf98a377814f70fc4a268b4fa77e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 2 +-
 nixos/tests/mediatomb.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..b3093e993fbf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -853,7 +853,7 @@ in
   mautrix-meta-sqlite = runTest ./matrix/mautrix-meta-sqlite.nix;
   mealie = runTest ./mealie.nix;
   mediamtx = runTest ./mediamtx.nix;
-  mediatomb = handleTest ./mediatomb.nix { };
+  mediatomb = runTest ./mediatomb.nix;
   mediawiki = handleTest ./mediawiki.nix { };
   meilisearch = runTest ./meilisearch.nix;
   memcached = runTest ./memcached.nix;
diff --git a/nixos/tests/mediatomb.nix b/nixos/tests/mediatomb.nix
index cf359d5928df..5ad4db4794f5 100644
--- a/nixos/tests/mediatomb.nix
+++ b/nixos/tests/mediatomb.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix {
+{
   name = "mediatomb";
 
   nodes = {
