From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] sni: init at 0.0.98
Date: Wed, 13 Nov 2024 00:59:59 +0000
Message-ID: <355563.patch.5948ea21c828@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/5948ea21c8282f4b46dc3470316d29dea1efce72
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sni/package.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sn/sni/package.nix

diff --git a/pkgs/by-name/sn/sni/package.nix b/pkgs/by-name/sn/sni/package.nix
new file mode 100644
index 000000000000..d3d476b52b6b
--- /dev/null
+++ b/pkgs/by-name/sn/sni/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libayatana-appindicator,
+  gtk3,
+  pkg-config,
+}:
+
+buildGoModule rec {
+  pname = "sni";
+  version = "0.0.98";
+
+  src = fetchFromGitHub {
+    owner = "alttpo";
+    repo = "sni";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-UwNWsmydhv6uOJijq5y8PIaDUxO+VSa0gu90gbp0MVw=";
+  };
+
+  vendorHash = "sha256-5qdNOUUlHILjJnRkcw58ZvDx1RMi1luWsBGcxyDCW3U=";
+
+  buildInputs = [
+    libayatana-appindicator
+    gtk3
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  subPackages = [ "cmd/sni" ];
+
+  meta = {
+    changelog = "https://github.com/alttpo/sni/releases/tag/v${version}";
+    description = "SNES Interface with gRPC API";
+    homepage = "https://github.com/alttpo/sni";
+    license = lib.licenses.mit;
+    mainProgram = "sni";
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
