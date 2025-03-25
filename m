From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nextcloud-news-updater: remove, unmaintained
Date: Tue, 25 Mar 2025 12:45:34 +0000
Message-ID: <393069.patch.21954cf09b63@nixpkgs.nixlore.dev>
In-Reply-To: <393069@nixpkgs.nixlore.dev>
References: <393069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393069/commits/21954cf09b63698212cbd73dd05c5e90e1e3395b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 pkgs/servers/nextcloud/news-updater.nix       | 28 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 3 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/servers/nextcloud/news-updater.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3c28e71bb8b1..df6841c1b0a9 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -598,6 +598,8 @@
 
 - hddfancontrol has been updated to major release 2. See the [migration guide](https://github.com/desbma/hddfancontrol/tree/master?tab=readme-ov-file#migrating-from-v1x), as there are breaking changes.
 
+- `nextcloud-news-updater` is unmaintained and was removed from nixpkgs.
+
 - `services.cloudflared` now uses a dynamic user, and its `user` and `group` options have been removed. If the user or group is still necessary, they can be created manually.
 
 - The Home Assistant module has new options {option}`services.home-assistant.blueprints.automation`, `services.home-assistant.blueprints.script`, and {option}`services.home-assistant.blueprints.template` that allow for the declarative installation of [blueprints](https://www.home-assistant.io/docs/blueprint/) into the appropriate configuration directories.
diff --git a/pkgs/servers/nextcloud/news-updater.nix b/pkgs/servers/nextcloud/news-updater.nix
deleted file mode 100644
index f26ba5fdaff4..000000000000
--- a/pkgs/servers/nextcloud/news-updater.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchurl,
-  python3Packages,
-  php,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "nextcloud-news-updater";
-  version = "11.0.0";
-
-  src = fetchurl {
-    url = "mirror://pypi/n/nextcloud_news_updater/nextcloud_news_updater-${version}.tar.gz";
-    sha256 = "bc2055c16f0dbf610b7e17650508a18fa5a1de652ecdf69c5d4073c97376e9cf";
-  };
-
-  doCheck = false;
-
-  propagatedBuildInputs = [ php ];
-
-  meta = {
-    description = "Fast parallel feed updater for the Nextcloud news app";
-    mainProgram = "nextcloud-news-updater";
-    homepage = "https://github.com/nextcloud/news-updater";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ schneefux ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fd1e82d28a68..69fe37aeb8ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1072,6 +1072,7 @@ mapAliases {
     first on 24.05 because Nextcloud doesn't support upgrades across multiple major versions!
   ''; # Added 2024-06-25
   nextcloud27Packages = throw "Nextcloud27 is EOL!"; # Added 2024-06-25
+  nextcloud-news-updater = throw "nextcloud-news-updater has been removed because the project is unmaintained"; # Added 2025-03-28
   nagiosPluginsOfficial = monitoring-plugins;
   neochat = makePlasma5Throw "neochat"; # added 2022-05-10
   nerdfonts = throw ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1319f5d2667..9713a34fe557 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4239,8 +4239,6 @@ with pkgs;
   nextcloud30Packages = callPackage ../servers/nextcloud/packages { ncVersion = "30"; };
   nextcloud31Packages = callPackage ../servers/nextcloud/packages { ncVersion = "31"; };
 
-  nextcloud-news-updater = callPackage ../servers/nextcloud/news-updater.nix { };
-
   nextcloud-notify_push = callPackage ../servers/nextcloud/notify_push.nix { };
 
   inherit (callPackages ../applications/networking/cluster/nomad { })
