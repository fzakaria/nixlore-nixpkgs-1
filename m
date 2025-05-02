From: "JachinShen" <jachinshen@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] code-cursor: redirect cursor-url-handler.desktop to correct cursor binary path
Date: Fri, 02 May 2025 03:30:01 +0000
Message-ID: <403522.patch.2ee9201368e3@nixpkgs.nixlore.dev>
In-Reply-To: <403522@nixpkgs.nixlore.dev>
References: <403522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403522/commits/2ee9201368e389a831bd3f3cba104058c45d64b6
X-GitHub-Login: JachinShen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index ffbb707574f9..bd3e6ad0c304 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -159,6 +159,7 @@ stdenvNoCC.mkDerivation {
 
       # Fix the desktop file to point to the correct location
       substituteInPlace $out/share/applications/cursor.desktop --replace-fail "/usr/share/cursor/cursor" "$out/bin/cursor"
+      substituteInPlace $out/share/applications/cursor-url-handler.desktop --replace-fail "/usr/share/cursor/cursor" "$out/bin/cursor"
 
       wrapProgram $out/bin/cursor \
         --add-flags "--update=false" \
