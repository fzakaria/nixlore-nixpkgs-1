From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Return cross pkgs to test perf
Date: Tue, 10 Sep 2024 17:51:07 +0000
Message-ID: <341067.patch.39b3bc1df9c1@nixpkgs.nixlore.dev>
In-Reply-To: <341067@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067/commits/39b3bc1df9c1b22b3eb9c50822ca605a863981c3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/impure.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 4d847e280f4b..463de791a1a6 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -86,4 +86,5 @@ assert args ? system -> !(args ? localSystem);
 
 import ./. (builtins.removeAttrs args [ "system" ] // {
   inherit config overlays localSystem;
+  crossSystem = { config = "aarch64-unknown-linux-gnu"; };
 })
