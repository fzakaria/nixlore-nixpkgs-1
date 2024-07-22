From: "Matias Zwinger" <matias.zwinger@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cross-seed: init at 6.8.4
Date: Mon, 22 Jul 2024 20:58:32 +0000
Message-ID: <329243.patch.299747728093@nixpkgs.nixlore.dev>
In-Reply-To: <329243@nixpkgs.nixlore.dev>
References: <329243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329243/commits/29974772809387ce18ed38e3ef45c10c8b809d38
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cross-seed/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/cr/cross-seed/package.nix

diff --git a/pkgs/by-name/cr/cross-seed/package.nix b/pkgs/by-name/cr/cross-seed/package.nix
new file mode 100644
index 000000000000..d756501dc150
--- /dev/null
+++ b/pkgs/by-name/cr/cross-seed/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "cross-seed";
+  version = "6.8.4";
+
+  src = fetchFromGitHub {
+    owner = "cross-seed";
+    repo = "cross-seed";
+    tag = "v${version}";
+    hash = "sha256-R0mgrRWb9pM7DWC4Y5cASkuwWBJAtk6iKz2tIa5rLVE=";
+  };
+
+  npmDepsHash = "sha256-1xP0KwuVZMeIxg3dXd0CAGW0517i/6WBu3qGOkwsoks=";
+
+  meta = {
+    description = "Fully-automatic torrent cross-seeding with Torznab";
+    homepage = "https://cross-seed.org";
+    license = lib.licenses.asl20;
+    mainProgram = "cross-seed";
+    maintainers = with lib.maintainers; [ mkez ];
+  };
+}
