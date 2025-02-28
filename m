From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib.systems: mark LLVM libc as static
Date: Fri, 28 Feb 2025 02:23:02 +0000
Message-ID: <385706.patch.05219927d04b@nixpkgs.nixlore.dev>
In-Reply-To: <385706@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706/commits/05219927d04b130cabee3d780606910c2cfd08bd
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ec0106a13dac..3b6840720147 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -200,7 +200,7 @@ let
       # don't support dynamic linking, but don't get the `staticMarker`.
       # `pkgsStatic` sets `isStatic=true`, so `pkgsStatic.hostPlatform` always
       # has the `staticMarker`.
-      isStatic = final.isWasi || final.isRedox;
+      isStatic = final.isWasi || final.isRedox || final.isLLVMLibc;
 
       # Just a guess, based on `system`
       inherit
