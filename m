From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dave: remove
Date: Mon, 03 Feb 2025 14:45:50 +0000
Message-ID: <379110.patch.9bb8bf29f800@nixpkgs.nixlore.dev>
In-Reply-To: <379110@nixpkgs.nixlore.dev>
References: <379110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379110/commits/9bb8bf29f8002afed50432247cff19398ce6e0cb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dave/package.nix | 39 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/da/dave/package.nix

diff --git a/pkgs/by-name/da/dave/package.nix b/pkgs/by-name/da/dave/package.nix
deleted file mode 100644
index 638a790dc504..000000000000
--- a/pkgs/by-name/da/dave/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "dave";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "micromata";
-    repo = "dave";
-    rev = "v${version}";
-    hash = "sha256-JgRclcSrdgTXBuU8attSbDhRj4WUGXSpKTrUZ8mP5ns=";
-  };
-
-  vendorHash = "sha256-yo6DEvKnCQak+MrpIIDU4DkRhRP+HeJXLV87NRf6g/c=";
-
-  subPackages = [
-    "cmd/dave"
-    "cmd/davecli"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-    "-X main.builtBy=nixpkgs"
-  ];
-
-  meta = {
-    homepage = "https://github.com/micromata/dave";
-    description = "Totally simple and very easy to configure stand alone webdav server";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lunik1 ];
-    mainProgram = "dave";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403a59eaad18..a7f851f9aa2d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -298,6 +298,7 @@ mapAliases {
   dart_stable = throw "'dart_stable' has been renamed to/replaced by 'dart'"; # Converted to throw 2024-10-17
   dart-sass-embedded = throw "dart-sass-embedded has been removed from nixpkgs, as is now included in Dart Sass itself.";
   dat = nodePackages.dat;
+  dave = throw "'dave' has been removed as it has been archived upstream. Consider using 'webdav' instead"; # Added 2025-02-03
   dbeaver = throw "'dbeaver' has been renamed to/replaced by 'dbeaver-bin'"; # Added 2024-05-16
   dbus-map = throw "'dbus-map' has been dropped as it is unmaintained"; # Added 2024-11-01
   deadpixi-sam = deadpixi-sam-unstable;
