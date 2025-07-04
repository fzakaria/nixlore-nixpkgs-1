From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allfollow: init at 0-unstable-2024-08-31
Date: Fri, 04 Jul 2025 05:30:37 +0000
Message-ID: <422286.patch.558a64be47e3@nixpkgs.nixlore.dev>
In-Reply-To: <422286@nixpkgs.nixlore.dev>
References: <422286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422286/commits/558a64be47e34336a2eaa2b3c25118f7fe65c316
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/allfollow/package.nix | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/al/allfollow/package.nix

diff --git a/pkgs/by-name/al/allfollow/package.nix b/pkgs/by-name/al/allfollow/package.nix
new file mode 100644
index 000000000000..1a6c51719812
--- /dev/null
+++ b/pkgs/by-name/al/allfollow/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "allfollow";
+  version = "0-unstable-2024-08-31";
+
+  src = fetchFromGitHub {
+    owner = "spikespaz";
+    repo = "allfollow";
+    rev = "b3caf2b7c13697469e3aebe8205f5035b1e2abd1";
+    hash = "sha256-VztTuzCXMvczCzngyZ+tKsi4ak5b0QeTDNlfgmCoRqw=";
+  };
+
+  cargoHash = "sha256-GRuLVYtFkzFPos1kJv51yPseFY+kWKT2oC91Kvo7pTo=";
+
+  meta = {
+    description = ''
+      CLI tool to deduplicate your Nix flake's inputs as if you added `inputs.*.inputs.*.follows = "*" everywhere
+    '';
+    homepage = "https://github.com/spikespaz/allfollow";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "allfollow";
+  };
+}
