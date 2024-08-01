From: "Taufik Hidayat" <tfkhdyt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] geminicommit: init at 0.1.0
Date: Thu, 01 Aug 2024 08:21:21 +0000
Message-ID: <331478.patch.5f9f5cde9dab@nixpkgs.nixlore.dev>
In-Reply-To: <331478@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478/commits/5f9f5cde9dabb60f5ece4c22730dab72eaf48440
X-GitHub-Login: tfkhdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/ge/geminicommit/package.nix | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ge/geminicommit/package.nix

diff --git a/pkgs/by-name/ge/geminicommit/package.nix b/pkgs/by-name/ge/geminicommit/package.nix
new file mode 100644
index 000000000000..b720ae748434
--- /dev/null
+++ b/pkgs/by-name/ge/geminicommit/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "geminicommit";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "tfkhdyt";
+    repo = "geminicommit";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-wfSYR458uK47JtsiNrD3f6bD5HcfFf5WxlKdx8oLidY=";
+  };
+
+  vendorHash = "sha256-N1c0b+eGaIvXJ4p3ovDypGRIn8wCwemFoNm9CvItz6E=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "CLI that writes your git commit messages for you with Google Gemini AI";
+    homepage = "https://github.com/tfkhdyt/geminicommit";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tfkhdyt ];
+    mainProgram = "geminicommit";
+  };
+}
