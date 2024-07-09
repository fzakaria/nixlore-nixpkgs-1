From: "mslxl" <i@mslxl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpeditor: file desktop exec path
Date: Tue, 09 Jul 2024 03:55:23 +0000
Message-ID: <325725.patch.96f3e44ef934@nixpkgs.nixlore.dev>
In-Reply-To: <325725@nixpkgs.nixlore.dev>
References: <325725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325725/commits/96f3e44ef9348531315bc242362a733a1fd1185e
X-GitHub-Login: mslxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/cpeditor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/cpeditor/default.nix b/pkgs/applications/editors/cpeditor/default.nix
index 48e00514cbed..d90ab0861407 100644
--- a/pkgs/applications/editors/cpeditor/default.nix
+++ b/pkgs/applications/editors/cpeditor/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/Core/Runner.cpp --replace-fail "/bin/bash" "${runtimeShell}"
+    substituteInPlace dist/linux/cpeditor.desktop --replace-fail 'Exec=/usr/bin/cpeditor' "Exec=cpeditor"
   '';
 
   meta = with lib; {
