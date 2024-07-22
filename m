From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradle.fetchDeps: fix evaluation on Nix 2.3.18
Date: Mon, 22 Jul 2024 18:07:10 +0000
Message-ID: <329212.patch.2b7232de1eac@nixpkgs.nixlore.dev>
In-Reply-To: <329212@nixpkgs.nixlore.dev>
References: <329212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329212/commits/2b7232de1eac33c5a9b81d22fef0c2064fce848b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2.3, lists aren't able to be compared with `<`, but
`builtins.compareVersions` does exist.
---
 .../development/tools/build-managers/gradle/fetch-deps.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
index f4485609f65f..304898c0131c 100644
--- a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
@@ -123,10 +123,9 @@ let
 
             fileList = builtins.filter (x: lib.hasPrefix xmlBase x && x != url) (builtins.attrNames finalData);
             jarPomList = map parseArtifactUrl fileList;
-            sortedJarPomList =
-              lib.sort
-                (a: b: lib.splitVersion a.version < lib.splitVersion b.version)
-                jarPomList;
+
+            sortByVersion = a: b: (builtins.compareVersions a.version b.version) < 0;
+            sortedJarPomList = lib.sort sortByVersion jarPomList;
 
             uniqueVersionFiles =
               builtins.map ({ i, x }: x)
