From: "Arbel Arad" <arbel@spacetime.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesspass-client: init at 0.9.0
Date: Thu, 13 Mar 2025 13:24:43 +0000
Message-ID: <389505.patch.d6b8e3d03bda@nixpkgs.nixlore.dev>
In-Reply-To: <389505@nixpkgs.nixlore.dev>
References: <389505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389505/commits/d6b8e3d03bda1c2a3f2bdf2897eeeae3a57974f3
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lesspass-client/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/le/lesspass-client/package.nix

diff --git a/pkgs/by-name/le/lesspass-client/package.nix b/pkgs/by-name/le/lesspass-client/package.nix
new file mode 100644
index 000000000000..e83604da263d
--- /dev/null
+++ b/pkgs/by-name/le/lesspass-client/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lesspass-client";
+  version = "0.9.0";
+
+  src = fetchFromGitLab {
+    owner = "ogarcia";
+    repo = "lesspass-client";
+    tag = version;
+    hash = "sha256-ugmnwN/YDoDrcl2u6O+fMfZdHW9raojy0op6F8KSzCs=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-P0VMeul9j41FRVbBzR+TLa85iJ/ETjlw9ZDecdxTRCs=";
+
+  nativeBuildInputs = [
+    openssl
+  ];
+
+  OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
+  OPENSSL_DIR = "${lib.getDev openssl}";
+
+  meta = {
+    description = "LessPass API client library and CLI written in Rust";
+    homepage = "https://gitlab.com/ogarcia/lesspass-client";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ arbel-arad ];
+    mainProgram = "lesspass-client";
+  };
+}
