From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] dezoomify-rs: init at 2.12.4
Date: Thu, 22 Aug 2024 10:51:36 +0000
Message-ID: <336519.patch.a27cf6fa732e@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/a27cf6fa732e813044274b346210dbf71f95853b
X-GitHub-Login: RCoeurjoly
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
