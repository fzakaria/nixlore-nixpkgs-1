From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usage: init at 0.3.1
Date: Mon, 23 Sep 2024 12:15:41 +0000
Message-ID: <343947.patch.08d1584a0b8e@nixpkgs.nixlore.dev>
In-Reply-To: <343947@nixpkgs.nixlore.dev>
References: <343947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343947/commits/08d1584a0b8e74b00d9fb4972283e2ac6dc82f4d
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
