From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid: remove duplicate, broken d-bus service
Date: Sun, 12 Jan 2025 21:09:03 +0000
Message-ID: <373282.patch.6e2cebe753ff@nixpkgs.nixlore.dev>
In-Reply-To: <373282@nixpkgs.nixlore.dev>
References: <373282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373282/commits/6e2cebe753ff7b82d7fbd84328b6c758c7a363af
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index 63a9a0343518..38ec36105055 100644
--- a/pkgs/by-name/wa/waydroid/package.nix
+++ b/pkgs/by-name/wa/waydroid/package.nix
@@ -67,6 +67,11 @@ python3Packages.buildPythonApplication rec {
     "SYSCONFDIR=$(out)/etc"
   ];
 
+  postInstall = ''
+    # points to an invalid path and causes duplication with the d-bus service on NixOS
+    rm $out/share/dbus-1/system-services/id.waydro.Container.service
+  '';
+
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
 
