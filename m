From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] komac: remove `with lib` from meta
Date: Tue, 15 Oct 2024 20:27:26 +0000
Message-ID: <348876.patch.f40a7a80c469@nixpkgs.nixlore.dev>
In-Reply-To: <348876@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876/commits/f40a7a80c46993f6e7888e8fdf3589af9a8de4b9
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
index 3e5186ec4851..3dc39722343c 100644
--- a/pkgs/by-name/ko/komac/package.nix
+++ b/pkgs/by-name/ko/komac/package.nix
@@ -51,12 +51,12 @@ rustPlatform.buildRustPackage {
     command = "komac --version";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Community Manifest Creator for WinGet";
     homepage = "https://github.com/russellbanks/Komac";
     changelog = "https://github.com/russellbanks/Komac/releases/tag/${src.rev}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ kachick HeitorAugustoLN ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kachick HeitorAugustoLN ];
     mainProgram = "komac";
   };
 }
