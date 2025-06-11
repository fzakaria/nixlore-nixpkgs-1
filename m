From: "Sebastian Rasor" <92653912+sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix minor issue in actual service
Date: Wed, 11 Jun 2025 13:00:38 +0000
Message-ID: <415852.patch.0dbf6ba35a82@nixpkgs.nixlore.dev>
In-Reply-To: <415852@nixpkgs.nixlore.dev>
References: <415852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415852/commits/0dbf6ba35a82f667823a6484e7dec57c39c8baa8
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/actual.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index af15471521f1..150426ed762e 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -75,7 +75,7 @@ in
         User = "actual";
         Group = "actual";
         StateDirectory = "actual";
-        WorkingDirectory = dataDir;
+        WorkingDirectory = cfg.settings.dataDir;
         LimitNOFILE = "1048576";
         PrivateTmp = true;
         PrivateDevices = true;
