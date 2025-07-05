From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcagent: init at 0.1.0
Date: Sat, 05 Jul 2025 01:14:53 +0000
Message-ID: <422575.patch.0db06a37df5c@nixpkgs.nixlore.dev>
In-Reply-To: <422575@nixpkgs.nixlore.dev>
References: <422575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422575/commits/0db06a37df5c3cbc77379d4943b2c169cd767522
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcagent/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/lc/lcagent/package.nix

diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
new file mode 100644
index 000000000000..94afaa9b7281
--- /dev/null
+++ b/pkgs/by-name/lc/lcagent/package.nix
@@ -0,0 +1,45 @@
+{
+  fetchFromGitea,
+  lib,
+  stdenv,
+  flex,
+  bison,
+  librecast,
+  libsodium,
+  lcrq,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lcagent";
+  version = "0.1.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "librecast";
+    repo = "lcagent";
+    tag = finalAttrs.version;
+    hash = "sha256-Kr3VQ56V+Neo4CrKX5AasuftXNNJCx4NnsPz1UBBCog=";
+  };
+
+  buildInputs = [
+    bison
+    flex
+    lcrq
+    librecast
+    libsodium
+  ];
+  installFlags = [ "PREFIX=$(out)" ];
+  doCheck = true;
+
+  meta = {
+    changelog = "https://codeberg.org/librecast/lcagent/src/tag/v${finalAttrs.version}/CHANGELOG.md";
+    description = "lcagent is the Librecast multicast agent.";
+    mainProgram = "lcagent";
+    homepage = "https://librecast.net/lcagent.html";
+    license = [
+      lib.licenses.gpl2Only
+      lib.licenses.gpl3Only
+    ];
+    maintainers = with lib.maintainers; [ jleightcap ];
+    platforms = lib.platforms.gnu;
+  };
+})
