From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libiberty: fix references to /usr/bin/uname for FreeBSD build system
Date: Sun, 17 Nov 2024 17:00:08 +0000
Message-ID: <356763.patch.d77191f776ca@nixpkgs.nixlore.dev>
In-Reply-To: <356763@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763/commits/d77191f776ca1809609c98cf968b8e4ef2f8e0d3
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiberty/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libiberty/package.nix b/pkgs/by-name/li/libiberty/package.nix
index 2040ef3bee08..fc7584e484df 100644
--- a/pkgs/by-name/li/libiberty/package.nix
+++ b/pkgs/by-name/li/libiberty/package.nix
@@ -14,6 +14,12 @@ stdenv.mkDerivation {
 
   postUnpack = "sourceRoot=\${sourceRoot}/libiberty";
 
+  # needed until config scripts are updated to not use /usr/bin/uname on FreeBSD native
+  # updateAutotoolsGnuConfigScriptsHook doesn't seem to work here
+  postPatch = ''
+    substituteInPlace ../config.guess --replace-fail /usr/bin/uname uname
+  '';
+
   configureFlags = [ "--enable-install-libiberty" ]
     ++ lib.optional (!staticBuild) "--enable-shared";
 
