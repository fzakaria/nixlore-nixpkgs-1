From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.networking: start network-online.target manually
Date: Fri, 01 Mar 2024 00:41:33 +0000
Message-ID: <292472.patch.b1fd84f6ec16@nixpkgs.nixlore.dev>
In-Reply-To: <292472@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472/commits/b1fd84f6ec16aec5fa8cd65201b3fc856188f7d6
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is done to avoid future problems for when `network-online.target` doesn't depend on `multi-user.target`
---
 nixos/tests/networking/networkmanager.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
index 14dbafc6305d..e654e37d7efb 100644
--- a/nixos/tests/networking/networkmanager.nix
+++ b/nixos/tests/networking/networkmanager.nix
@@ -50,6 +50,7 @@ let
       };
       testScript = ''
         start_all()
+        router.systemctl("start network-online.target")
         router.wait_for_unit("network-online.target")
         client.wait_for_unit("NetworkManager.service")
 
@@ -77,6 +78,7 @@ let
       };
       testScript = ''
         start_all()
+        router.systemctl("start network-online.target")
         router.wait_for_unit("network-online.target")
         client.wait_for_unit("NetworkManager.service")
 
@@ -113,6 +115,7 @@ let
       };
       testScript = ''
         start_all()
+        router.systemctl("start network-online.target")
         router.wait_for_unit("network-online.target")
         dynamic.wait_for_unit("NetworkManager.service")
         static.wait_for_unit("NetworkManager.service")
