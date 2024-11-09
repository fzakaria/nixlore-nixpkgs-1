From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mihomo-party: 1.5.8 -> 1.5.10
Date: Sat, 09 Nov 2024 21:28:09 +0000
Message-ID: <354854.patch.284f1370b8d5@nixpkgs.nixlore.dev>
In-Reply-To: <354854@nixpkgs.nixlore.dev>
References: <354854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354854/commits/284f1370b8d56aa6887cb6802863c250f82bcc83
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 8 ++++----
 pkgs/by-name/mi/mihomo-party/update.sh   | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 04f536af2b7e..322587f92a44 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,18 +15,18 @@
   libGL,
 }:
 let
-  version = "1.5.8";
+  version = "1.5.10";
   src =
     let
       inherit (stdenv.hostPlatform) system;
-      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      selectSystem = attrs: attrs.${system};
       suffix = selectSystem {
         x86_64-linux = "amd64";
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-zfvvyOZt8PHEkcPad4fHK6IXvn9MKiK+XkmvjZpVXuE=";
-        aarch64-linux = "sha256-aRl6HEwWsNLg3FNha5b61kEDty65VKVTjsS7cBjDMNQ=";
+        x86_64-linux = "sha256-G3EomRE4hb6qSqFd6WctqBttWJVTpprsEq+V+1jIqEc=";
+        aarch64-linux = "sha256-coWnfTYY97Ga38+WdFMihgitg8WTvwpYdF5CUA12d5A=";
       };
     in
     fetchurl {
diff --git a/pkgs/by-name/mi/mihomo-party/update.sh b/pkgs/by-name/mi/mihomo-party/update.sh
index f096a7b942f2..380b997c2512 100755
--- a/pkgs/by-name/mi/mihomo-party/update.sh
+++ b/pkgs/by-name/mi/mihomo-party/update.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
 
-latestTag=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
 latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; mihomo-party.version" | tr -d '"')
 
