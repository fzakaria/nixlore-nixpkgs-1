From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.push-receiver: mark as broken
Date: Sat, 17 May 2025 10:13:01 +0000
Message-ID: <407876.patch.310d0a163f6c@nixpkgs.nixlore.dev>
In-Reply-To: <407876@nixpkgs.nixlore.dev>
References: <407876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407876/commits/310d0a163f6cad9c2a39c1a9a967b717e899a886
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issues with protobuf and unmaintained
---
 pkgs/development/python-modules/push-receiver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/push-receiver/default.nix b/pkgs/development/python-modules/push-receiver/default.nix
index d5f4732bb313..db7d6a16f16d 100644
--- a/pkgs/development/python-modules/push-receiver/default.nix
+++ b/pkgs/development/python-modules/push-receiver/default.nix
@@ -33,5 +33,7 @@ buildPythonPackage rec {
     description = "Subscribe to GCM/FCM and receive notifications";
     license = licenses.unlicense;
     maintainers = with maintainers; [ veehaitch ];
+    # Unmaintained and build issue with new protobuf
+    broken = true;
   };
 }
