From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory-preview: init at 1.20.0-rc.8
Date: Fri, 03 Jan 2025 07:02:33 +0000
Message-ID: <370522.patch.43efd4321417@nixpkgs.nixlore.dev>
In-Reply-To: <370522@nixpkgs.nixlore.dev>
References: <370522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370522/commits/43efd4321417e2e25346dffb39305ed684356dd6
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vi/vintagestory-preview/package.nix       | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/vi/vintagestory-preview/package.nix

diff --git a/pkgs/by-name/vi/vintagestory-preview/package.nix b/pkgs/by-name/vi/vintagestory-preview/package.nix
new file mode 100644
index 000000000000..25ba0fb11e42
--- /dev/null
+++ b/pkgs/by-name/vi/vintagestory-preview/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  vintagestory,
+  fetchurl,
+  makeDesktopItem,
+}:
+let
+  version = "1.20.0-rc.8";
+in
+vintagestory.overrideAttrs {
+  pname = "vintagestory-preview";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://cdn.vintagestory.at/gamefiles/unstable/vs_client_linux-x64_${version}.tar.gz";
+    hash = "sha256-/MPR6PAkZv93zT6YbJatg67aRYfzp9vFRY82gtVksAs=";
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "vintagestory-preview";
+      desktopName = "Vintage Story Preview";
+      exec = "vintagestory";
+      icon = "vintagestory";
+      comment = "Innovate and explore in a sandbox world";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [ NotAShelf ];
+}
