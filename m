From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usage: init at 0.3.1
Date: Sun, 29 Sep 2024 07:23:49 +0000
Message-ID: <345237.patch.2e74e35bbc89@nixpkgs.nixlore.dev>
In-Reply-To: <345237@nixpkgs.nixlore.dev>
References: <345237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345237/commits/2e74e35bbc89eaad3289ffcd457c609b65df1238
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 08d1584a0b8e74b00d9fb4972283e2ac6dc82f4d)
---
 pkgs/by-name/us/usage/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/us/usage/package.nix

diff --git a/pkgs/by-name/us/usage/package.nix b/pkgs/by-name/us/usage/package.nix
new file mode 100644
index 000000000000..96406b363602
--- /dev/null
+++ b/pkgs/by-name/us/usage/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  usage,
+  testers,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "jdx";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "jdx";
+    repo = "usage";
+    rev = "v${version}";
+    hash = "sha256-9zQ+gkBVhzjqSIieGjxoD9vc7999lfRQ7awkvlEkseE=";
+  };
+
+  cargoHash = "sha256-4ebjD1Tf7F2YyNrF7eEi2yKonctprnyu4nMf+vE2whY=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = usage; };
+  };
+
+  meta = {
+    homepage = "https://usage.jdx.dev";
+    description = "Specification for CLIs";
+    changelog = "https://github.com/jdx/usage/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ konradmalik ];
+    mainProgram = "usage";
+  };
+}
