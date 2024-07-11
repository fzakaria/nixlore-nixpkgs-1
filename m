From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] linux/hardened: fix syntax in update-script
Date: Thu, 11 Jul 2024 15:06:40 +0000
Message-ID: <326330.patch.0a1933676580@nixpkgs.nixlore.dev>
In-Reply-To: <326330@nixpkgs.nixlore.dev>
References: <326330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326330/commits/0a193367658061914e877c4373fc3885cd8d0a05
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 161aa16c6d292122f7b55647ae9b39381e1aff43)
---
 pkgs/os-specific/linux/kernel/hardened/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
index 1e34ca209aa9..8b46137afb37 100755
--- a/pkgs/os-specific/linux/kernel/hardened/update.py
+++ b/pkgs/os-specific/linux/kernel/hardened/update.py
@@ -158,7 +158,7 @@ def fetch_patch(*, name: str, release_info: ReleaseInfo) -> Optional[Patch]:
 
 def parse_version(version_str: str) -> Version:
     version: Version = []
-    for component in re.split('\.|\-', version_str):
+    for component in re.split(r'\.|\-', version_str):
         try:
             version.append(int(component))
         except ValueError:
