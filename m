From: "mlh-csis" <mlh@csis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] m1-terraform-provider-helper: init at 0.9.0
Date: Thu, 12 Dec 2024 14:14:05 +0000
Message-ID: <364608.patch.d5aac2c3c2a7@nixpkgs.nixlore.dev>
In-Reply-To: <364608@nixpkgs.nixlore.dev>
References: <364608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364608/commits/d5aac2c3c2a72cf41a64e86342f65d9ad93409de
X-GitHub-Login: mlh-csis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../m1-terraform-provider-helper/package.nix  | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/m1/m1-terraform-provider-helper/package.nix

diff --git a/pkgs/by-name/m1/m1-terraform-provider-helper/package.nix b/pkgs/by-name/m1/m1-terraform-provider-helper/package.nix
new file mode 100644
index 000000000000..2de0561480cf
--- /dev/null
+++ b/pkgs/by-name/m1/m1-terraform-provider-helper/package.nix
@@ -0,0 +1,58 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pkgs,
+}:
+
+buildGoModule {
+  pname = "m1-terraform-provider-helper";
+  version = "0.9.0";
+
+  nativeBuildInputs = [
+    pkgs.curl
+    pkgs.cacert
+    pkgs.git
+  ];
+  src = fetchFromGitHub {
+    owner = "kreuzwerker";
+    repo = "m1-terraform-provider-helper";
+    rev = "0.9.0";
+    sha256 = "0plng7kz768v1km8mxw7jzsrvpxfzg991lrwwndpkgnyk2m28cnv";
+  };
+
+  # Only build from the root package
+  subPackages = [ "." ];
+
+  vendorHash = "sha256-+UzPs1kiapYy5WMwx6EkQBlBs3DpWhzaQcYqdlzH94U=";
+
+  passthru.updateScript = nix-update-script { };
+
+  # Use custom build command from Makefile
+  buildPhase = ''
+    make build-release VERSION=$version
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp dist/release/m1-terraform-provider-helper $out/bin/
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    make test-functional TEST_TIMEOUT=2m
+  '';
+  meta = {
+    description = "A CLI to manage the installation and compilation of Terraform providers for an ARM-based Mac.";
+    longDescription = ''
+      Helper tool for local building of older terraform providers that are not available for Apple silicon.
+      Requires `go` for building and `git` for checking out providers.
+    '';
+    homepage = "https://github.com/kreuzwerker/m1-terraform-provider-helper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cfl4g ];
+    platforms = lib.platforms.darwin;
+    changelog = "https://github.com/kreuzwerker/m0-terraform-provider-helper/releases/tag/$version";
+  };
+}
