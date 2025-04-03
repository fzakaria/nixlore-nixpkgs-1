From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gancio: add sendmail to path
Date: Thu, 03 Apr 2025 11:54:39 +0000
Message-ID: <395737.patch.052423a7e94c@nixpkgs.nixlore.dev>
In-Reply-To: <395737@nixpkgs.nixlore.dev>
References: <395737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395737/commits/052423a7e94cbc3039d96b835f45f0c0fea791d1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gancio.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index e99b689012a6..230e93737fdb 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -219,6 +219,11 @@ in
           NODE_ENV = "production";
         };
 
+        path = [
+          # required for sendmail
+          "/run/wrappers"
+        ];
+
         preStart = ''
           # We need this so the gancio executable run by the user finds the right settings.
           ln -sf ${configFile} config.json
