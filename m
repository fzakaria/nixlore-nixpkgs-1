From: "PixelSergey" <sergey.ichtchenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meow: init at 2.1.3
Date: Mon, 16 Sep 2024 14:51:52 +0000
Message-ID: <342323.patch.bfdf2d54fc10@nixpkgs.nixlore.dev>
In-Reply-To: <342323@nixpkgs.nixlore.dev>
References: <342323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342323/commits/bfdf2d54fc103576dc622199693f782e7445215b
X-GitHub-Login: PixelSergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meow/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/me/meow/package.nix

diff --git a/pkgs/by-name/me/meow/package.nix b/pkgs/by-name/me/meow/package.nix
new file mode 100644
index 000000000000..afadac89b9b8
--- /dev/null
+++ b/pkgs/by-name/me/meow/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "meow";
+  version = "2.1.3";
+
+  src = fetchFromGitHub {
+    owner = "PixelSergey";
+    repo = "meow";
+    rev = "v${version}";
+    hash = "sha256-PB871c137uxxPaYbV6NB8kECVUrQWTeVz0ciVLHrph4=";
+  };
+
+  cargoHash = "sha256-4BoKZUgt4jf8jy2HU3J6RuT0GXNqkJnBUR09wNlNm7E=";
+
+  postInstall = ''
+    ln -s $out/bin/meow-cli $out/bin/meow
+  '';
+
+  meta = {
+    description = "Print ASCII cats to your terminal";
+    homepage = "https://github.com/PixelSergey/meow";
+    license = lib.licenses.mit;
+    mainProgram = "meow";
+    maintainers = with lib.maintainers; [ pixelsergey ];
+  };
+}
