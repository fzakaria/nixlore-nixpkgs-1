From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrock: init at 1.1.2
Date: Wed, 26 Mar 2025 02:43:06 +0000
Message-ID: <393275.patch.9e42f69919c8@nixpkgs.nixlore.dev>
In-Reply-To: <393275@nixpkgs.nixlore.dev>
References: <393275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393275/commits/9e42f69919c8bcc64ecec48d3e5c490439409f4b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/xr/xrock/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrock/package.nix

diff --git a/pkgs/by-name/xr/xrock/package.nix b/pkgs/by-name/xr/xrock/package.nix
new file mode 100644
index 000000000000..d4ea29f37c77
--- /dev/null
+++ b/pkgs/by-name/xr/xrock/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  lib,
+  libusb1,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xrock";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "xboot";
+    repo = "xrock";
+    tag = "v${version}";
+    hash = "sha256-4b/Us0UybWL2XQOqwR36TAEUmbx3WOtKi6H9VYetweA=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libusb1 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp xrock $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Low-level tooling for working with Rockchip SoCs";
+    homepage = "https://github.com/xboot/xrock";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felixsinger ];
+    platforms = lib.platforms.linux;
+    mainProgram = "xrock";
+  };
+}
