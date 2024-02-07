From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube-viewer: init at 1.8.6
Date: Wed, 07 Feb 2024 12:36:29 +0000
Message-ID: <286986.patch.325e064323be@nixpkgs.nixlore.dev>
In-Reply-To: <286986@nixpkgs.nixlore.dev>
References: <286986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286986/commits/325e064323bee725f0ff8149952225ae677dfdbe
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Author: haruki7049 <tontonkirikiri@gmail.com>
Co-Authored-By: cab <cab@cab.moe>
---
 pkgs/by-name/pe/peertube-viewer/package.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/pe/peertube-viewer/package.nix

diff --git a/pkgs/by-name/pe/peertube-viewer/package.nix b/pkgs/by-name/pe/peertube-viewer/package.nix
new file mode 100644
index 000000000000..5d3583c2f73c
--- /dev/null
+++ b/pkgs/by-name/pe/peertube-viewer/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  youtube-dl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "peertube-viewer";
+  version = "1.8.6";
+
+  src = fetchFromGitLab {
+    owner = "peertube-viewer";
+    repo = "peertube-viewer-rs";
+    rev = "v1.8.6";
+    hash = "sha256-ZzeWk01migUrKR7GndtNo0kLYSCUXCg0H0eCXgrDXaM==";
+  };
+
+  cargoHash = "sha256-5u5240PL5cKhnHsT7sRdccrbZBAbRN+fa+FhJP1gX/4==";
+
+  meta = with lib; {
+    description = "A simple CLI browser for the peertube federated video platform";
+    homepage = "https://gitlab.com/peertube-viewer/peertube-viewer-rs";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ haruki7049 ];
+  };
+}
