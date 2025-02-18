From: "jaroslavpesek" <jaroslav.pesek@fit.cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfds: init at 0.5.0
Date: Tue, 18 Feb 2025 15:57:27 +0000
Message-ID: <383140.patch.3daceab3ef04@nixpkgs.nixlore.dev>
In-Reply-To: <383140@nixpkgs.nixlore.dev>
References: <383140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383140/commits/3daceab3ef04f753d0eb266da5fc09dee24813f4
X-GitHub-Login: jaroslavpesek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfds/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libfds/package.nix

diff --git a/pkgs/by-name/li/libfds/package.nix b/pkgs/by-name/li/libfds/package.nix
new file mode 100644
index 000000000000..877b6cef3b69
--- /dev/null
+++ b/pkgs/by-name/li/libfds/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  libxml2,
+  lz4,
+  zstd,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libfds";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "CESNET";
+    repo = "libfds";
+    tag = "v${version}";
+    hash = "sha256-rYEUjMnKPxE0HxPZZ58DwrhPb89NpIjEnftqbsfkvTU=";
+  };
+
+  buildInputs = [
+    libxml2
+    lz4
+    zstd
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Components for parsing and processing IPFIX Messages";
+    homepage = "https://github.com/CESNET/libfds";
+    changelog = "https://github.com/CESNET/libfds/releases/tag/v${version}";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jaroslavpesek ];
+  };
+}
