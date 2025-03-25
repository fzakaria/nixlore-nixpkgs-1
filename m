From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.peft: mark as broken on darwin
Date: Tue, 25 Mar 2025 09:34:46 +0000
Message-ID: <393024.patch.6f466bed87bc@nixpkgs.nixlore.dev>
In-Reply-To: <393024@nixpkgs.nixlore.dev>
References: <393024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393024/commits/6f466bed87bcb3d68e8ff01c85d095ae5ddead2e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peft/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/peft/default.nix b/pkgs/development/python-modules/peft/default.nix
index 72fa440e924a..89d5219f6c9b 100644
--- a/pkgs/development/python-modules/peft/default.nix
+++ b/pkgs/development/python-modules/peft/default.nix
@@ -48,5 +48,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/huggingface/peft/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ bcdarwin ];
+    badPlatforms = [
+      # No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
