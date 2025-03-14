From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocsp-server: init at 0.4.1
Date: Fri, 14 Mar 2025 09:05:52 +0000
Message-ID: <389763.patch.5af69717872d@nixpkgs.nixlore.dev>
In-Reply-To: <389763@nixpkgs.nixlore.dev>
References: <389763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389763/commits/5af69717872d896c2a6a5de60d2baa964953d732
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocsp-server/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/oc/ocsp-server/package.nix

diff --git a/pkgs/by-name/oc/ocsp-server/package.nix b/pkgs/by-name/oc/ocsp-server/package.nix
new file mode 100644
index 000000000000..b5b9bbbde056
--- /dev/null
+++ b/pkgs/by-name/oc/ocsp-server/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  perl,
+  libmysqlclient,
+  mariadb,
+  postgresql,
+  mbedtls,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ocsp-server";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "DorianCoding";
+    repo = "OCSP-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xYZ2NM+U7ZW5xDKVUhT+s66i/d7zaDLBbSbr6TDOG0o=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-RFrm2dtjJ2VvOg8ee54ps8MuWgsV0kd9rhpzOFTem2k=";
+
+  nativeBuildInputs = [
+    pkg-config
+    perl
+    libmysqlclient
+  ];
+
+  buildInputs = [
+    openssl
+    mariadb
+    postgresql
+    mbedtls
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "OCSP responder fetching certificate status from MySQL/MariaDB database";
+    homepage = "https://github.com/DorianCoding/OCSP-server";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "ocsp-server";
+  };
+})
