From: "Nurali Aslanbekov" <ilarvne@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regname: init at 0.1.0
Date: Wed, 09 Apr 2025 19:36:36 +0000
Message-ID: <397457.patch.7fce4af214be@nixpkgs.nixlore.dev>
In-Reply-To: <397457@nixpkgs.nixlore.dev>
References: <397457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397457/commits/7fce4af214be2b47c7c301ff73a6df50af690394
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regname/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/re/regname/package.nix

diff --git a/pkgs/by-name/re/regname/package.nix b/pkgs/by-name/re/regname/package.nix
new file mode 100644
index 000000000000..77c74957a9a9
--- /dev/null
+++ b/pkgs/by-name/re/regname/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "regname";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "linkdd";
+    repo = "regname";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zKsWEjFMTFibzfZ2dEc+RN74Ih1jr9vJhOUU0gY1rYE=";
+  };
+
+  cargoHash = "sha256-6iRDUOXPDzlD11JEL4at+z3aWkhn/dECtl7y2/vGMwo=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Mass renamer TUI written in Rust";
+    homepage = "https://github.com/linkdd/regname";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ilarvne ];
+    mainProgram = "regname";
+  };
+})
