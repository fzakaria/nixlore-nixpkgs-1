From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pulseaudio: remove comments from Bash code
Date: Fri, 04 Oct 2024 02:18:13 +0000
Message-ID: <346301.patch.3fdada38d2c4@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/3fdada38d2c42692b4573a2e458ae54d98618b48
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 6dc15daa06e4..2396b21a4936 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -229,7 +229,10 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + ''
       moveToOutput lib/cmake "$dev"
-      rm -f $out/.bin-unwrapped/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps
+    ''
+    # qpaeq is a separated package, because of specific dependencies
+    + ''
+      rm -f $out/.bin-unwrapped/qpaeq
 
       cp config.h $dev/include/pulse
     '';
