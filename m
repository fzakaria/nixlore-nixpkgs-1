From: "hand7s" <litvinovb0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoofdpi: init at 0.10.12
Date: Tue, 27 Aug 2024 20:12:55 +0000
Message-ID: <337785.patch.a65cc681d665@nixpkgs.nixlore.dev>
In-Reply-To: <337785@nixpkgs.nixlore.dev>
References: <337785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337785/commits/a65cc681d6650ccd64864c71db5ec84dc97dcd2b
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  spoofdpi: default.nix renamed to package.nix
---
 pkgs/by-name/sp/spoofdpi/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/sp/spoofdpi/package.nix

diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
new file mode 100644
index 000000000000..21254670442f
--- /dev/null
+++ b/pkgs/by-name/sp/spoofdpi/package.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, buildGoModule, ... }:
+
+buildGoModule rec {
+  pname = "SpoofDPI";
+  version = "0.10.12";
+
+  src = fetchFromGitHub {
+    owner = "xvzc";
+    repo = "${pname}";
+    rev = "${version}";
+    hash = "sha256-BNOfhCBuvro9nD9y6NLklTSmhYk5gFOOaDn+58a7SLs=";
+  };
+
+  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
+
+  meta = with lib; {
+    homepage = "https://github.com/xvzc/SpoofDPI";
+    description = "A simple and fast anti-censorship tool written in Go";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ s0me1newithhand7s ];
+  };
+}
