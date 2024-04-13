From: "colbs255" <colby@dev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottom: add desktop file
Date: Sat, 13 Apr 2024 23:22:56 +0000
Message-ID: <303923.patch.7c6344a39ab5@nixpkgs.nixlore.dev>
In-Reply-To: <303923@nixpkgs.nixlore.dev>
References: <303923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303923/commits/7c6344a39ab5d6a4af574eb875db8dbf24c23809
X-GitHub-Login: colbs255
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/bottom/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
index b325d7b66c41..bef7d0e4264f 100644
--- a/pkgs/tools/system/bottom/default.nix
+++ b/pkgs/tools/system/bottom/default.nix
@@ -34,6 +34,8 @@ rustPlatform.buildRustPackage rec {
     installShellCompletion \
       target/tmp/bottom/completion/btm.{bash,fish} \
       --zsh target/tmp/bottom/completion/_btm
+
+    install -Dm444 desktop/bottom.desktop -t $out/share/applications
   '';
 
   BTM_GENERATE = true;
