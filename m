From: "Nurali Aslanbekov" <ilarvne@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hours: init at 0.5.0
Date: Sun, 06 Apr 2025 10:39:37 +0000
Message-ID: <396527.patch.283d2c569c8b@nixpkgs.nixlore.dev>
In-Reply-To: <396527@nixpkgs.nixlore.dev>
References: <396527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396527/commits/283d2c569c8b3e4bf8c74c0dff3d2e220fe9344d
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hours/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ho/hours/package.nix

diff --git a/pkgs/by-name/ho/hours/package.nix b/pkgs/by-name/ho/hours/package.nix
new file mode 100644
index 000000000000..48c2ab726889
--- /dev/null
+++ b/pkgs/by-name/ho/hours/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "hours";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "dhth";
+    repo = "hours";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B9M02THTCrr7ylbbflpkpTFMuoIwV2O0PQKOKbyxYPg=";
+  };
+
+  vendorHash = "sha256-5lhn0iTLmXUsaedvtyaL3qWLosmQaQVq5StMDl7pXXI=";
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "No-frills time tracking toolkit for command line nerds";
+    homepage = "https://github.com/dhth/hours";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ilarvne ];
+    platforms = lib.platforms.unix;
+    mainProgram = "hours";
+  };
+})
