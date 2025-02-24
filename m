From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] texpresso.tectonic: fix meta
Date: Mon, 24 Feb 2025 08:57:05 +0000
Message-ID: <384706.patch.573d8406491e@nixpkgs.nixlore.dev>
In-Reply-To: <384706@nixpkgs.nixlore.dev>
References: <384706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384706/commits/573d8406491e92ac6097aeba3b973a820e77a8c2
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texpresso/tectonic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
index cd8baeee21b2..2beebaf35263 100644
--- a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
+++ b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
@@ -28,5 +28,7 @@ tectonic-unwrapped.overrideAttrs (finalAttrs: prevAttrs: {
             # renamed to texpresso-tonic
             rm $out/bin/nextonic
           '';
-          meta.mainProgram = "texpresso-tonic";
+          meta = prevAttrs.meta // {
+            mainProgram = "texpresso-tonic";
+          };
 })
