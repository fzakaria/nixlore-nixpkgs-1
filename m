From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.torchsnapshot: disable for darwin again
Date: Fri, 28 Mar 2025 02:08:28 +0000
Message-ID: <393885.patch.15082e8f73f2@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885/commits/15082e8f73f20c812312250443d9ca4fbf7929ee
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It no longer fails due to missing torch.distributed; but it still fails
to pass the test suite nevertheless.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/torchsnapshot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/torchsnapshot/default.nix b/pkgs/development/python-modules/torchsnapshot/default.nix
index 6b4ee0faf986..90e4c3f2dbbf 100644
--- a/pkgs/development/python-modules/torchsnapshot/default.nix
+++ b/pkgs/development/python-modules/torchsnapshot/default.nix
@@ -67,5 +67,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/pytorch/torchsnapshot/releases/tag/${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    badPlatforms = [
+      # test suite gets stuck and eventually times out with: "torch.distributed.DistNetworkError: The client socket has timed out after"
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
