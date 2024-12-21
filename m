From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] color-scheme-generator: init at 0.9.2.1
Date: Sat, 21 Dec 2024 23:40:59 +0000
Message-ID: <367239.patch.e8d0bd308501@nixpkgs.nixlore.dev>
In-Reply-To: <367239@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239/commits/e8d0bd308501eedf844e46b847ffff7ba6e84801
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/color-scheme-generator/package.nix     | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/co/color-scheme-generator/package.nix

diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
new file mode 100644
index 000000000000..07e9e21d60bf
--- /dev/null
+++ b/pkgs/by-name/co/color-scheme-generator/package.nix
@@ -0,0 +1,44 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  sqlite,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "color-scheme-generator";
+  version = "0.9.2.1";
+
+  src = fetchFromGitHub {
+    owner = "nikolaizombie1";
+    repo = "color_scheme_generator";
+    tag = "v${version}";
+    hash = "sha256-tSoM6MP58vOoKRMQjNq8nKMiVTfS9N/mckchAPcUM0g=";
+  };
+
+  cargoHash = "sha256-A8ld2c8ZcqaZN29Fz085FQy8UpugIDMOKT01r+SfCcc=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  meta = {
+    description = "Quickly generate color schemes for waybar from an image.";
+    longDescription = ''
+      color_scheme_generator is a command line utility used to analyze images and generate color themes from them given a path to an image.
+      This command line utility behaves like a standard UNIX utility where the path to the image can be either piped in or sent a command line argument.
+      The intended purpose of this application is to automatically create color themes for Waybar, but it can be used for the bar in AwesomeWM or other applications to theme based on the on an image. This utility has a cache for the image analysis. This means that once an image has been analyzed once, the result will be saved in the cache and when an image is analyzed again, the results will be returned instantly
+    '';
+    homepage = "https://github.com/nikolaizombie1/color_scheme_generator";
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ nikolaizombie1 ];
+  };
+}
