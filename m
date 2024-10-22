From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] earthlyls: init at 0.5.3
Date: Tue, 22 Oct 2024 00:13:04 +0000
Message-ID: <350376.patch.5683ab548a8c@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/5683ab548a8c72d8385e54c506d412b0c26474f1
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/earthlyls/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ea/earthlyls/package.nix

diff --git a/pkgs/by-name/ea/earthlyls/package.nix b/pkgs/by-name/ea/earthlyls/package.nix
new file mode 100644
index 000000000000..07bb178a341e
--- /dev/null
+++ b/pkgs/by-name/ea/earthlyls/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+
+  earthlyls,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "earthlyls";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "glehmann";
+    repo = "earthlyls";
+    rev = version;
+    hash = "sha256-wn+6Aa4xTC5o4S+N7snB/vlyw0i23XkmaXUmrhfXuaA=";
+  };
+
+  cargoHash = "sha256-eKBNZiFvIBuNPqDzMOa6J0UR4CIgi9OUowRaFSgi7Fg=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = earthlyls; };
+  };
+
+  meta = {
+    description = "Earthly language server";
+    homepage = "https://github.com/glehmann/earthlyls";
+    changelog = "https://github.com/glehmann/earthlyls/releases/tag/${version}";
+    license = lib.licenses.mit;
+    mainProgram = "earthlyls";
+    maintainers = with lib.maintainers; [ paveloom ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
