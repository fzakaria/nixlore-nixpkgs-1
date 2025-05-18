From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luarocks-packages-updater: run nix fmt automatically
Date: Sun, 18 May 2025 23:25:15 +0000
Message-ID: <408546.patch.f6b2b5ea2ada@nixpkgs.nixlore.dev>
In-Reply-To: <408546@nixpkgs.nixlore.dev>
References: <408546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408546/commits/f6b2b5ea2ada993a7ee6ac63e1df8db55844179e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dont have time to invest in updating upstream formatting. Just format
with configured formatter.
---
 pkgs/by-name/lu/luarocks-packages-updater/updater.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index c89600a55cfa..4aa7ea6b9db0 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -143,6 +143,9 @@ class LuaEditor(pluginupdate.Editor):
 
         print(f"updated {outfilename}")
 
+        # Format the generated file with nix fmt
+        subprocess.run(["nix", "fmt", outfilename], check=True)
+
     @property
     def attr_path(self):
         return "luaPackages"
