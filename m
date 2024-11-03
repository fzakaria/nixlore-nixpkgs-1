From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-search: init at 0.4.0
Date: Sun, 03 Nov 2024 09:54:43 +0000
Message-ID: <353323.patch.ca7cf8285336@nixpkgs.nixlore.dev>
In-Reply-To: <353323@nixpkgs.nixlore.dev>
References: <353323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353323/commits/ca7cf8285336e094567d6d6332780b854e0c13a9
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description: Nix-channel-compatible package search
Homepage: https://github.com/diamondburned/nix-search
---
 pkgs/by-name/ni/nix-search/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-search/package.nix

diff --git a/pkgs/by-name/ni/nix-search/package.nix b/pkgs/by-name/ni/nix-search/package.nix
new file mode 100644
index 000000000000..9e8342414b5b
--- /dev/null
+++ b/pkgs/by-name/ni/nix-search/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "nix-search";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "diamondburned";
+    repo = "nix-search";
+    rev = "v${version}";
+    hash = "sha256-dOdcXKfSwi0THOjtgP3O/46SWoUY+T7LL9nGwOXXJfw=";
+  };
+
+  vendorHash = "sha256-bModWDH5Htl5rZthtk/UTw/PXT+LrgyBjsvE6hgIePY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nix-channel-compatible package search";
+    homepage = "https://github.com/diamondburned/nix-search";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "nix-search";
+    maintainers = with lib.maintainers; [ azuwis ];
+    platforms = lib.platforms.all;
+  };
+}
