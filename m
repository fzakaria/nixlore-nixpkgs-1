From: "hand7s" <litvinovb0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spoofdpi: init at 0.10.12
Date: Tue, 27 Aug 2024 20:45:36 +0000
Message-ID: <337795.patch.39190e44d41b@nixpkgs.nixlore.dev>
In-Reply-To: <337795@nixpkgs.nixlore.dev>
References: <337795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337795/commits/39190e44d41bd51110deb4cf8c2f41827c3909d8
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Radik Islamov <vizid1337@gmail.com>
---
 pkgs/by-name/sp/spoofdpi/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sp/spoofdpi/package.nix

diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
new file mode 100644
index 000000000000..5c3e30f342a6
--- /dev/null
+++ b/pkgs/by-name/sp/spoofdpi/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  ...
+}:
+
+buildGoModule rec {
+  pname = "SpoofDPI";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "xvzc";
+    repo = "SpoofDPI";
+    rev = "v${version}";
+    hash = "sha256-GdGOnaIDy7XWWo0MOu+HfQcLrW/PDlRxf0y1jjJrZNQ=";
+  };
+
+  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
+
+  meta = {
+    homepage = "https://github.com/xvzc/SpoofDPI";
+    description = "A simple and fast anti-censorship tool written in Go";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ s0me1newithhand7s ];
+  };
+}
