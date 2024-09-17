From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maubot: fix "Incomplete URL substring sanitization" in plugins update script
Date: Tue, 17 Sep 2024 13:31:39 +0000
Message-ID: <342541.patch.1c4d950be626@nixpkgs.nixlore.dev>
In-Reply-To: <342541@nixpkgs.nixlore.dev>
References: <342541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342541/commits/1c4d950be62611eef1634f90695f52d576abc1ad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The string 'github.com' may be at an arbitrary position in the sanitized [domain name].
---
 pkgs/tools/networking/maubot/plugins/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/maubot/plugins/update.py b/pkgs/tools/networking/maubot/plugins/update.py
index d787f1f25095..e0c7c717e5c4 100755
--- a/pkgs/tools/networking/maubot/plugins/update.py
+++ b/pkgs/tools/networking/maubot/plugins/update.py
@@ -73,7 +73,7 @@ def process_repo(path: str, official: bool):
         'description': desc,
         'homepage': origurl,
     }
-    if domain.endswith('github.com'):
+    if domain == 'github.com':
         owner, repo = query.split('/')
         ret['github'] = {
             'owner': owner,
