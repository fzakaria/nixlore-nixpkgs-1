From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.{idea,pycharm}-community-src: Update readme.md
Date: Thu, 09 Jan 2025 14:30:27 +0000
Message-ID: <372390.patch.0d08d0f17cb0@nixpkgs.nixlore.dev>
In-Reply-To: <372390@nixpkgs.nixlore.dev>
References: <372390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372390/commits/0d08d0f17cb03bb22897c36d16dd734e12590eb5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 234481593572f273e5dc1b8ff84694ee3e067eba)
---
 pkgs/applications/editors/jetbrains/readme.md | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 8908d0b29633..b863bcf48288 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -19,10 +19,14 @@ To test the build process of every IDE (as well as the process for adding plugin
  - This will update binary IDEs and plugins, and automatically commit them
  - Source builds need a bit more effort, as they **aren't automated at the moment**:
    - Find the build of the stable release you want to target (usually different for pycharm and idea, should have three components)
-   - I find this at https://jetbrains.com/updates/updates.xml (search for `product name="`, then `fullNumber`)
+   - Build number is avaliable on JetBrains website:
+     - IDEA: https://www.jetbrains.com/idea/download/other.html
+     - PyCharm: https://www.jetbrains.com/pycharm/download/other.html
    - Update the `version` & `buildNumber` fields in source/default.nix
    - Empty the `ideaHash`, `androidHash`, `jpsHash` and `restarterHash` (only `ideaHash` and `restarterHash` changes on a regular basis) fields and try to build to get the new hashes
-   - Run `nix build .#jetbrains.(idea/pycharm)-community-src.src.src`, then `./source/build_maven.py source/idea_maven_artefacts.json result/`
+   - Run these commands respectively:
+     - `nix build .#jetbrains.idea-community-src.src.src && ./source/build_maven.py source/idea_maven_artefacts.json result/` for IDEA
+     - `nix build .#jetbrains.pycharm-community-src.src.src && ./source/build_maven.py source/pycharm_maven_artefacts.json result/` for PyCharm
    - Update `source/brokenPlugins.json` (from https://plugins.jetbrains.com/files/brokenPlugins.json)
    - Do a test build
    - If it succeeds, make a PR/merge
