From: "Aaron VerDow" <aaron@verdow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flamelens: init at 0.3.1
Date: Mon, 17 Feb 2025 17:18:07 +0000
Message-ID: <382873.patch.306f4436bcac@nixpkgs.nixlore.dev>
In-Reply-To: <382873@nixpkgs.nixlore.dev>
References: <382873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382873/commits/306f4436bcac26c12d183c9d65dc79a0e7ded21b
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flamelens/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/fl/flamelens/package.nix

diff --git a/pkgs/by-name/fl/flamelens/package.nix b/pkgs/by-name/fl/flamelens/package.nix
new file mode 100644
index 000000000000..d001696af476
--- /dev/null
+++ b/pkgs/by-name/fl/flamelens/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "flamelens";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "YS-L";
+    repo = "flamelens";
+    tag = "v${version}";
+    hash = "sha256-cvsBeV9pdgr8V+82Fw/XZS1Ljq/7ff4JYMHnNxqNvOM=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-FIIt8RwPaPrVG3D9FoMjR4L81NzUrKZsAeW2AJkBG1o=";
+
+  meta = {
+    description = "Interactive flamegraph viewer in the terminal";
+    homepage = "https://github.com/YS-L/flamelens";
+    changelog = "https://github.com/YS-L/flamelens/releases/tag/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.averdow ];
+  };
+}
