From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gapcast: init at 1.0.3
Date: Tue, 10 Sep 2024 09:53:28 +0000
Message-ID: <340971.patch.922260030165@nixpkgs.nixlore.dev>
In-Reply-To: <340971@nixpkgs.nixlore.dev>
References: <340971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340971/commits/922260030165b119e39eb281953ebeb2f2d63536
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

802.11 broadcast analyzer & injector

https://github.com/ANDRVV/gapcast
---
 pkgs/by-name/ga/gapcast/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ga/gapcast/package.nix

diff --git a/pkgs/by-name/ga/gapcast/package.nix b/pkgs/by-name/ga/gapcast/package.nix
new file mode 100644
index 000000000000..c68e19f64022
--- /dev/null
+++ b/pkgs/by-name/ga/gapcast/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
+  xorg,
+}:
+
+buildGoModule rec {
+  pname = "gapcast";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "ANDRVV";
+    repo = "gapcast";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ei5XfcnbUoegB8lNEEQ3PrCzNJGaVeVd2lfrMWYoODw=";
+  };
+
+  vendorHash = "sha256-jn0zTorp/rkd91+ZGDbsNVcTxEndFMMrsb+/dGrZcy4=";
+
+  buildInputs = [
+    libpcap
+    xorg.libX11
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "802.11 broadcast analyzer & injector";
+    homepage = "https://github.com/ANDRVV/gapcast";
+    changelog = "https://github.com/ANDRVV/gapcast/releases/tag/v${version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "gapcast";
+    broken = stdenv.isDarwin;
+  };
+}
