From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] discord: update script read version from api endpoint
Date: Tue, 24 Sep 2024 12:43:32 +0000
Message-ID: <344204.patch.a447eafe40b1@nixpkgs.nixlore.dev>
In-Reply-To: <344204@nixpkgs.nixlore.dev>
References: <344204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344204/commits/a447eafe40b12f0797aa9b18fa762b2d765c16df
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/darwin.nix | 11 +++++------
 .../networking/instant-messengers/discord/linux.nix  | 12 ++++++------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
index aff995a1cee4..a59ab5b38400 100644
--- a/pkgs/applications/networking/instant-messengers/discord/darwin.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
@@ -51,14 +51,13 @@ stdenv.mkDerivation {
     inherit disableBreakingUpdates;
     updateScript = writeScript "discord-update-script" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl gnugrep common-updater-scripts
-      set -x
+      #!nix-shell -i bash -p curl jq common-updater-scripts
       set -eou pipefail;
-      url=$(curl -sI "https://discordapp.com/api/download/${
+      api_url="https://discord.com/api/updates/${
         builtins.replaceStrings [ "discord-" "discord" ] [ "" "stable" ] pname
-      }?platform=osx&format=dmg" | grep -oP 'location: \K\S+')
-      version=''${url##https://dl*.discordapp.net/apps/osx/}
-      version=''${version%%/*.dmg}
+      }?platform=osx"
+      response=$(curl -s "$api_url")
+      version=$(echo "$response" | jq -r '.name')
       update-source-version ${lib.optionalString (!stdenv.buildPlatform.isDarwin) "pkgsCross.aarch64-darwin."}${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
     '';
   };
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index e0375ecf7b89..57e2871f3ef9 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -149,14 +149,14 @@ stdenv.mkDerivation rec {
     inherit disableBreakingUpdates;
     updateScript = writeScript "discord-update-script" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl gnugrep common-updater-scripts
+      #!nix-shell -i bash -p curl jq common-updater-scripts
       set -eou pipefail;
-      url=$(curl -sI "https://discordapp.com/api/download/${
+      api_url="https://discord.com/api/updates/${
         builtins.replaceStrings [ "discord-" "discord" ] [ "" "stable" ] pname
-      }?platform=linux&format=tar.gz" | grep -oP 'location: \K\S+')
-      version=''${url##https://dl*.discordapp.net/apps/linux/}
-      version=''${version%%/*.tar.gz}
-      update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
+      }?platform=linux"
+      response=$(curl -s "$api_url")
+      version=$(echo "$response" | jq -r '.name')
+      update-source-version ${lib.optionalString (!stdenv.buildPlatform.isLinux) "pkgsCross.x86_64-linux."}${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
     '';
   };
 }
