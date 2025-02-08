From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marwaita-icons: temporarily set dontCheckForBrokenSymlinks
Date: Sat, 08 Feb 2025 20:17:53 +0000
Message-ID: <380447.patch.b9b3987e260f@nixpkgs.nixlore.dev>
In-Reply-To: <380447@nixpkgs.nixlore.dev>
References: <380447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380447/commits/b9b3987e260f62782760857c89907aa3f0191843
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marwaita-icons/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
index b8cd39c7150f..7debe1ed1568 100644
--- a/pkgs/by-name/ma/marwaita-icons/package.nix
+++ b/pkgs/by-name/ma/marwaita-icons/package.nix
@@ -31,6 +31,9 @@ stdenvNoCC.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
+  # FIXME: https://github.com/darkomarko42/Marwaita-Icons/issues/3
+  dontCheckForBrokenSymlinks = true;
+
   installPhase = ''
     runHook preInstall
 
