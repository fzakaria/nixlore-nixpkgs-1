From: "hogcycle" <nate@gysli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yoink: init at 0.5.0
Date: Thu, 16 May 2024 04:42:55 +0000
Message-ID: <312119.patch.3eea303691e0@nixpkgs.nixlore.dev>
In-Reply-To: <312119@nixpkgs.nixlore.dev>
References: <312119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312119/commits/3eea303691e02d6fa9c9446ab97329176ec3b227
X-GitHub-Login: ngysling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoink/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/yo/yoink/package.nix

diff --git a/pkgs/by-name/yo/yoink/package.nix b/pkgs/by-name/yo/yoink/package.nix
new file mode 100644
index 000000000000..83c767fe0c17
--- /dev/null
+++ b/pkgs/by-name/yo/yoink/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+let
+  version = "0.5.0";
+in
+buildGoModule {
+  pname = "yoink";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "MrMarble";
+    repo = "yoink";
+    rev = "v${version}";
+    hash = "sha256-9ftlAECywF4khH279h2qcSvKRDQX2I7GDQ7EYcEybL0=";
+  };
+
+  vendorHash = "sha256-cnfh2D/k4JP9BNlI+6FVLBFyk5XMIYG/DotUdAZaY0Q=";
+
+  meta = {
+    homepage = "https://github.com/MrMarble/yoink";
+    description = "Automatically download freeleech torrents";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hogcycle ];
+  };
+}
