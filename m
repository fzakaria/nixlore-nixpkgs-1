From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/testing: remove yet another source of unnecessary test rebuilds
Date: Tue, 27 Feb 2024 20:37:04 +0000
Message-ID: <291916.patch.d93db9066a77@nixpkgs.nixlore.dev>
In-Reply-To: <291916@nixpkgs.nixlore.dev>
References: <291916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291916/commits/d93db9066a7766de8ecacd4ef0a4d4e549f2c127
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nixos-test-base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
index 5f7564d640f9..d76a25361f8c 100644
--- a/nixos/lib/testing/nixos-test-base.nix
+++ b/nixos/lib/testing/nixos-test-base.nix
@@ -18,6 +18,7 @@ in
       # version number.
       config.system.nixos = {
         revision = mkForce "constant-nixos-revision";
+        versionSuffix = mkForce "test";
         label = mkForce "test";
       };
     }
