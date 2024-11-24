From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/haka: fix assert
Date: Sun, 24 Nov 2024 15:31:16 +0000
Message-ID: <358740.patch.6f22e5e97b9d@nixpkgs.nixlore.dev>
In-Reply-To: <358740@nixpkgs.nixlore.dev>
References: <358740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358740/commits/6f22e5e97b9dddbdd17a5e5ea815cff57f652943
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c99958613ddf26480115c2ff2846f0a7ca02c86)
---
 nixos/modules/services/security/haka.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/haka.nix b/nixos/modules/services/security/haka.nix
index 66666a57fd8e..4a6325d65ad1 100644
--- a/nixos/modules/services/security/haka.nix
+++ b/nixos/modules/services/security/haka.nix
@@ -124,7 +124,7 @@ in
       { assertion = cfg.pcap != cfg.nfqueue;
         message = "either pcap or nfqueue can be enabled, not both.";
       }
-      { assertion = cfg.nfqueue -> !dump.enable;
+      { assertion = cfg.nfqueue -> !cfg.dump.enable;
         message = "dump can only be used with nfqueue.";
       }
       { assertion = cfg.interfaces != [];
