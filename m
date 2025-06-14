From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smfh: init at 1
Date: Sat, 14 Jun 2025 10:42:32 +0000
Message-ID: <416664.patch.5fe092dd1efd@nixpkgs.nixlore.dev>
In-Reply-To: <416664@nixpkgs.nixlore.dev>
References: <416664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416664/commits/5fe092dd1efd902c09ab3ee0be581a511ea041be
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smfh/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sm/smfh/package.nix

diff --git a/pkgs/by-name/sm/smfh/package.nix b/pkgs/by-name/sm/smfh/package.nix
new file mode 100644
index 000000000000..d59d42a9221c
--- /dev/null
+++ b/pkgs/by-name/sm/smfh/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "smfh";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "feel-co";
+    repo = "smfh";
+    tag = finalAttrs.version;
+    hash = "sha256-/9Ww10kYopxfCNNnNDwENTubs7Wzqlw+O6PJAHNOYQw=";
+  };
+
+  cargoHash = "sha256-MpqbmhjNsE1krs7g3zWSXGxzb4G/A+cz/zxD2Jk2HC8=";
+
+  meta = {
+    description = "Sleek Manifest File Handler";
+    homepage = "https://github.com/feel-co/smfh";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      arthsmn
+      gerg-l
+    ];
+    mainProgram = "smfh";
+  };
+})
