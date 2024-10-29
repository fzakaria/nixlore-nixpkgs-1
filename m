From: "HackerNCoder" <hackerncoder@encryptionin.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] megasync: Wrap xorg.xrdb
Date: Tue, 29 Oct 2024 18:57:54 +0000
Message-ID: <352162.patch.f6bb4417aa9b@nixpkgs.nixlore.dev>
In-Reply-To: <352162@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162/commits/f6bb4417aa9b86f4239666c3f16b02d16fb0c3a1
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index 938795d001bb..6d9c23ce13da 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -31,6 +31,7 @@
   sqlite,
   unzip,
   wget,
+  xorg,
   zlib,
   qt5,
 }:
@@ -121,6 +122,10 @@ mkDerivation rec {
     (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/megasync --prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]}
+  '';
+
   meta = with lib; {
     description = "Easy automated syncing between your computers and your MEGA Cloud Drive";
     homepage = "https://mega.nz/";
