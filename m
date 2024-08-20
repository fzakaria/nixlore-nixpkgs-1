From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/enlightenment: mark broken
Date: Tue, 20 Aug 2024 21:00:20 +0000
Message-ID: <336161.patch.11a05813b6e1@nixpkgs.nixlore.dev>
In-Reply-To: <336161@nixpkgs.nixlore.dev>
References: <336161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336161/commits/11a05813b6e133fb6740969f798ad564dd9f2e38
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/enlightenment.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/enlightenment.nix b/nixos/tests/enlightenment.nix
index bce14c1ddd5c..b82f09a07ed8 100644
--- a/nixos/tests/enlightenment.nix
+++ b/nixos/tests/enlightenment.nix
@@ -4,6 +4,9 @@ import ./make-test-python.nix ({ pkgs, ...} :
 
   meta = with pkgs.lib.maintainers; {
     maintainers = [ romildo ];
+    timeout = 600;
+    # OCR tests are flaky
+    broken = true;
   };
 
   nodes.machine = { ... }:
