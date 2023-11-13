From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] distccMasquerade: add ar
Date: Mon, 13 Nov 2023 22:01:19 +0000
Message-ID: <267311.patch.7eb40a14dbfe@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/7eb40a14dbfebfae79341050809604583cf4df53
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/distcc/masq.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/misc/distcc/masq.nix b/pkgs/development/tools/misc/distcc/masq.nix
index 78cbccb2c565..7cb97ad5ab7d 100644
--- a/pkgs/development/tools/misc/distcc/masq.nix
+++ b/pkgs/development/tools/misc/distcc/masq.nix
@@ -42,6 +42,14 @@ stdenv.mkDerivation {
         ln -sf $bbin/*-as $out/bin/as
       done
     fi
+
+    if [ -f $bbin/ar ]; then
+      ln -s $bbin/ar $out/bin
+    else
+      for a in $bbin/*-ar; do
+        ln -sf $bbin/*-ar $out/bin/ar
+      done
+    fi
   '';
 
   meta = {
