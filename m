From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-converter: init at 0-unstable-2025-04-14
Date: Fri, 02 May 2025 08:20:58 +0000
Message-ID: <403576.patch.08b2bab3fd01@nixpkgs.nixlore.dev>
In-Reply-To: <403576@nixpkgs.nixlore.dev>
References: <403576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403576/commits/08b2bab3fd018e190b3955bc95fe6912db652387
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-converter/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-converter/package.nix

diff --git a/pkgs/by-name/ni/nix-converter/package.nix b/pkgs/by-name/ni/nix-converter/package.nix
new file mode 100644
index 000000000000..73345f86b63c
--- /dev/null
+++ b/pkgs/by-name/ni/nix-converter/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule {
+  pname = "nix-converter";
+  version = "0-unstable-2025-04-14";
+
+  src = fetchFromGitHub {
+    owner = "theobori";
+    repo = "nix-converter";
+    rev = "d06af43bf578f2650417600250e68782478ce98d";
+    hash = "sha256-/HEKbE1tLCGGu4xopky/02OWRt23UUTPKQCdi7ThCX8=";
+  };
+
+  vendorHash = "sha256-Ay1f9sk8RuJyOS7hl/lrscpxdlIgm9dMow/xTFoR+H4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "All-in-one converter configuration language to Nix and vice versa";
+    homepage = "https://github.com/theobori/nix-converter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      theobori
+      jaredmontoya
+    ];
+    mainProgram = "nix-converter";
+  };
+}
