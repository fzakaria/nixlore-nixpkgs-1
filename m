From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/gerrit: Limit access to cache directory to user and group
Date: Wed, 16 Oct 2024 12:25:01 +0000
Message-ID: <349017.patch.0eba68f191ab@nixpkgs.nixlore.dev>
In-Reply-To: <349017@nixpkgs.nixlore.dev>
References: <349017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349017/commits/0eba68f191ab4b741d26a84e7102e6b8cf10d47d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index acb2dfeeff54..ef95d7fb878b 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -215,6 +215,7 @@ in
 
       serviceConfig = {
         CacheDirectory = "gerrit";
+        CacheDirectoryMode = 750;
         DynamicUser = true;
         ExecStart = "${gerrit-cli}/bin/gerrit daemon --console-log";
         LimitNOFILE = 4096;
