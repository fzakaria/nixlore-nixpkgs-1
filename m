From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dezoomify-rs: init at 2.12.4
Date: Sat, 27 Jul 2024 11:35:12 +0000
Message-ID: <330389.patch.fc83b7abbdca@nixpkgs.nixlore.dev>
In-Reply-To: <330389@nixpkgs.nixlore.dev>
References: <330389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330389/commits/fc83b7abbdca87ca2d934e24fb49736abf1afc79
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dezoomify-rs/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/de/dezoomify-rs/package.nix

diff --git a/pkgs/by-name/de/dezoomify-rs/package.nix b/pkgs/by-name/de/dezoomify-rs/package.nix
new file mode 100644
index 000000000000..d2660fff82ab
--- /dev/null
+++ b/pkgs/by-name/de/dezoomify-rs/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dezoomify-rs";
+  version = "2.12.4";
+
+  src = fetchFromGitHub {
+    owner = "lovasoa";
+    repo = "dezoomify-rs";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-7CRwlnIItJ89qqemkJbx5QjcLrwYrvpcjVYX5ZWP0W4=";
+  };
+
+  cargoHash = "sha256-v48eM43+/dt2M1J9yfjfTpBetv6AA2Hhzu8rrL3gojg=";
+
+  checkFlags = [
+    # Tests failing due to networking errors in Nix build environment
+    "--skip=local_generic_tiles"
+    "--skip=custom_size_local_zoomify_tiles"
+  ];
+
+  meta = {
+    description = "Zoomable image downloader for Google Arts & Culture, Zoomify, IIIF, and others";
+    homepage = "https://github.com/lovasoa/dezoomify-rs/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fsagbuya ];
+    mainProgram = "dezoomify-rs";
+  };
+}
