From: "Axel Svensson" <mail@axelsvensson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-sign: Fix program name in help text
Date: Wed, 14 Aug 2024 16:25:13 +0000
Message-ID: <334657.patch.12b70760b708@nixpkgs.nixlore.dev>
In-Reply-To: <334657@nixpkgs.nixlore.dev>
References: <334657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334657/commits/12b70760b7086c28213f18318cbbc9631ebba034
X-GitHub-Login: svenssonaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf-sign/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdf-sign/package.nix b/pkgs/by-name/pd/pdf-sign/package.nix
index f226c2cb315f..ffa038690dcd 100644
--- a/pkgs/by-name/pd/pdf-sign/package.nix
+++ b/pkgs/by-name/pd/pdf-sign/package.nix
@@ -38,8 +38,11 @@ stdenv.mkDerivation {
     runHook preInstall
 
     for exe in "pdf-sign" "pdf-create-empty" "pdf-from-text"; do
-      install -Dm755 $exe -t $out/bin
-      wrapProgram $out/bin/$exe --prefix PATH : ${binPath}
+      # Install wrapped programs into $out/lib so that they are not renamed.
+      # Renaming them, like wrapProgram does, would produce the wrong output
+      # from `--help`.
+      install -Dm755 $exe -t $out/lib
+      makeWrapper $out/lib/$exe $out/bin/$exe --prefix PATH : ${binPath}
     done
 
     runHook postInstall
