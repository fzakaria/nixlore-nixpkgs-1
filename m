From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reader: init at 0.4.5
Date: Wed, 25 Sep 2024 17:49:06 +0000
Message-ID: <344489.patch.55b2896c69eb@nixpkgs.nixlore.dev>
In-Reply-To: <344489@nixpkgs.nixlore.dev>
References: <344489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344489/commits/55b2896c69ebb00a3f359d4d1f89cbd94051875a
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reader/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/re/reader/package.nix

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
new file mode 100644
index 000000000000..2d9d5a16a070
--- /dev/null
+++ b/pkgs/by-name/re/reader/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+let
+  self = buildGoModule {
+    pname = "reader";
+    version = "0.4.5";
+
+    src = fetchFromGitHub {
+      owner = "mrusme";
+      repo = "reader";
+      rev = "v${self.version}";
+      hash = "sha256-9hZ7ZS+p6PoLKcuHS2re537wxojN2SzhOm5gBuRX9Xc=";
+    };
+
+    vendorHash = "sha256-obYdifg3WrTyxgN/VtzgpL31ZOyPNtVT8UDQts0WodQ=";
+
+    meta = {
+      description = "Lightweight tool offering better readability of web pages on the CLI";
+      homepage = "https://github.com/mrusme/reader";
+      changelog = "https://github.com/mrusme/reader/releases";
+      license = lib.licenses.gpl3Plus;
+      maintainers = with lib.maintainers; [ theobori ];
+      mainProgram = "reader";
+    };
+  };
+in
+self
