From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entropy: init at 1.0.7
Date: Wed, 05 Jun 2024 17:51:13 +0000
Message-ID: <317517.patch.742c4b07746a@nixpkgs.nixlore.dev>
In-Reply-To: <317517@nixpkgs.nixlore.dev>
References: <317517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317517/commits/742c4b07746acb52693b0d74e6b04428b79827dd
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/en/entropy/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/en/entropy/package.nix

diff --git a/pkgs/by-name/en/entropy/package.nix b/pkgs/by-name/en/entropy/package.nix
new file mode 100644
index 000000000000..8d2315b565ad
--- /dev/null
+++ b/pkgs/by-name/en/entropy/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "entropy";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "EwenQuim";
+    repo = "entropy";
+    rev = "v${version}";
+    hash = "sha256-Wj+WSJ2dt4mE0yoMSYIQVNVklBxaTXwP2XND4+76VCI=";
+  };
+
+  vendorHash = "sha256-rELkSYwqfMFX++w6e7/7suzPaB91GhbqFsLaYCeeIm4=";
+
+  meta = {
+    description = "Tool to scan your codebase for high entropy lines, which are often secrets";
+    homepage = "https://github.com/EwenQuim/entropy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ starsep ];
+    mainProgram = "entropy";
+  };
+}
