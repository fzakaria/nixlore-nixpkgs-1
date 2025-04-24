From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equ: init at 1.2.5
Date: Thu, 24 Apr 2025 10:29:37 +0000
Message-ID: <401394.patch.75e4d40485a9@nixpkgs.nixlore.dev>
In-Reply-To: <401394@nixpkgs.nixlore.dev>
References: <401394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401394/commits/75e4d40485a9a75ecc1eab3eb1b290fabd7da8d4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equ/package.nix | 47 +++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/eq/equ/package.nix

diff --git a/pkgs/by-name/eq/equ/package.nix b/pkgs/by-name/eq/equ/package.nix
new file mode 100644
index 000000000000..fecc5242a798
--- /dev/null
+++ b/pkgs/by-name/eq/equ/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  makeBinaryWrapper,
+  zlib,
+  xorg,
+  fontconfig,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "equ";
+  version = "1.2.5";
+
+  src = fetchFromGitLab {
+    owner = "cznic";
+    repo = "equ";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+BCsJhXJgJc++9W4kf4xI6XwSV91R+jxqPOoRH9bd48=";
+  };
+
+  vendorHash = "sha256-I2yLiT1vYvv7x/lfsWp/5A/8800DNSKx8fRk6XeMmnk=";
+
+  # From some reason, wrapping is needed for the GUI - the Go package doesn't
+  # seem to demand these packages automatically.
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+  postInstall = ''
+    wrapProgram "$out/bin/equ" --prefix LD_LIBRARY_PATH ":" ${
+      lib.makeLibraryPath [
+        zlib
+        xorg.libXft
+        fontconfig.lib
+        xorg.libX11.out
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Plain TeX math editor";
+    homepage = "https://gitlab.com/cznic/equ";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "equ";
+  };
+})
