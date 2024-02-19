From: "Friedrich Altheide" <11352905+FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeself: Fix header path
Date: Mon, 19 Feb 2024 15:10:02 +0000
Message-ID: <289975.patch.fbbd135bc9a8@nixpkgs.nixlore.dev>
In-Reply-To: <289975@nixpkgs.nixlore.dev>
References: <289975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289975/commits/fbbd135bc9a891874b3c67dd7a8abaee82825d0b
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/makeself/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/makeself/default.nix b/pkgs/applications/misc/makeself/default.nix
index 7c2d33aebc00..d254fe267118 100644
--- a/pkgs/applications/misc/makeself/default.nix
+++ b/pkgs/applications/misc/makeself/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   '';
 
   fixupPhase = ''
-    sed -e "s|^HEADER=.*|HEADER=$out/share/${pname}-${version}/makeself-header.sh|" -i $out/bin/makeself
+    sed -e "s|^HEADER=.*|HEADER=$out/share/${pname}/makeself-header.sh|" -i $out/bin/makeself
   '';
 
   meta = with lib; {
