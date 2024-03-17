From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tantivy-cli: init at 0.14.0
Date: Sun, 17 Mar 2024 13:45:10 +0000
Message-ID: <296655.patch.629e5f2ab9ea@nixpkgs.nixlore.dev>
In-Reply-To: <296655@nixpkgs.nixlore.dev>
References: <296655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296655/commits/629e5f2ab9ea1fadb4bfffc787b722131e3fc650
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../search/tantivy-cli/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/search/tantivy-cli/default.nix

diff --git a/pkgs/applications/search/tantivy-cli/default.nix b/pkgs/applications/search/tantivy-cli/default.nix
new file mode 100644
index 000000000000..dab41b83f50b
--- /dev/null
+++ b/pkgs/applications/search/tantivy-cli/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, testers
+, tantivy-cli
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tantivy-cli";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "quickwit-oss";
+    repo = pname;
+    rev = version;
+    hash = "sha256-+UXN0nPmXMDQSAEhADb6GNYz5WhaxV35HjQMbuUodMk=";
+  };
+
+  cargoHash = "sha256-/LIgM1UwR6xY2izZNOg6rKYNUYJ+HK1tOY1X9LLaN18=";
+
+  passthru.tests.version = testers.testVersion {
+    package = tantivy-cli;
+  };
+
+  meta = with lib; {
+    description = "Command line interface for the tantivy search engine";
+    homepage = "https://github.com/quickwit-oss/tantivy-cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+    mainProgram = "tantivy-cli";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 750265b61931..feea627c7a7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35187,6 +35187,8 @@ with pkgs;
 
   tanka = callPackage ../applications/networking/cluster/tanka { };
 
+  tantivy-cli = callPackage ../applications/search/tantivy-cli { };
+
   teams = callPackage ../applications/networking/instant-messengers/teams { };
 
   teams-for-linux = callPackage ../applications/networking/instant-messengers/teams-for-linux {
