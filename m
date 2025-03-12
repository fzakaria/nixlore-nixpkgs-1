From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron-source: fix update script for electron >= 34
Date: Wed, 12 Mar 2025 11:19:21 +0000
Message-ID: <389193.patch.01fa9f84fa63@nixpkgs.nixlore.dev>
In-Reply-To: <389193@nixpkgs.nixlore.dev>
References: <389193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389193/commits/01fa9f84fa635347a507bb055be62407a3a2866c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4aecad9ce9f0835ab48767642911575761e91ee)
---
 pkgs/development/tools/electron/update.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 81e00691ae12..6bf5ee5aec26 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -189,7 +189,7 @@ class GitilesRepo(Repo):
 
         if url == "https://chromium.googlesource.com/chromium/src.git":
             self.args["postFetch"] = "rm -r $out/third_party/blink/web_tests; "
-            self.args["postFetch"] += "rm -r $out/third_party/hunspell/tests; "
+            self.args["postFetch"] += "rm -rf $out/third_party/hunspell/tests; "
             self.args["postFetch"] += "rm -r $out/content/test/data; "
             self.args["postFetch"] += "rm -rf $out/courgette/testdata; "
             self.args["postFetch"] += "rm -r $out/extensions/test/data; "
@@ -470,7 +470,7 @@ def get_electron_info(major_version: str) -> Tuple[str, str, GitHubRepo]:
             },
             **{
             f"checkout_{arch}": True
-            for arch in ["x64", "arm64", "arm", "x86", "mips", "mips64"]
+            for arch in ["x64", "arm64", "arm", "x86", "mips", "mips64", "ppc"]
             },
         },
         "src/electron",
