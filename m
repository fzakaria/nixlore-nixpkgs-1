From: "Bestest-Coder" <techlord18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frp: added more documentation Made module option documentation more in line with original example configuration
Date: Sun, 06 Apr 2025 21:42:02 +0000
Message-ID: <396657.patch.8026c978bb93@nixpkgs.nixlore.dev>
In-Reply-To: <396657@nixpkgs.nixlore.dev>
References: <396657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396657/commits/8026c978bb938701bd3de7cf816b6deb7a85b138
X-GitHub-Login: Bestest-Coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/frp.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index d592e89b7201..6c86d169c6a2 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -54,6 +54,15 @@ in
                 example = {
                   serverAddr = "x.x.x.x";
                   serverPort = 7000;
+                  proxies = [
+                    {
+                      name = "ssh";
+                      type = "tcp";
+                      localIP = "127.0.0.1";
+                      localPort = 22;
+                      remotePort = 6000;
+                    }
+                  ];
                 };
               };
             };
