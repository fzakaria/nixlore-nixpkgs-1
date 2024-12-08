From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-workstation: fix fhsenv version
Date: Sun, 08 Dec 2024 11:19:36 +0000
Message-ID: <363175.patch.a241ed984304@nixpkgs.nixlore.dev>
In-Reply-To: <363175@nixpkgs.nixlore.dev>
References: <363175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363175/commits/a241ed9843047244b11e1e0d6bab013961801c8a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmware-workstation/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 4aad879e7da0..49b634cee033 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -47,7 +47,8 @@ let
   };
 
   vmware-unpack-env = buildFHSEnv rec {
-    name = "vmware-unpack-env";
+    pname = "vmware-unpack-env";
+    inherit version;
     targetPkgs = pkgs: [ zlib ];
   };
 
