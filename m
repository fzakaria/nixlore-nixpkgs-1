From: "s0me1newithhand7s" <litvinovb0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret: add *bin files
Date: Wed, 07 May 2025 19:09:15 +0000
Message-ID: <405024.patch.cdae47b06c09@nixpkgs.nixlore.dev>
In-Reply-To: <405024@nixpkgs.nixlore.dev>
References: <405024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405024/commits/cdae47b06c093067eb11d0021e36ffb0753b68dd
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index d603a00a4bbf..ec1b06769263 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -44,9 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/usr/share/zapret/init.d/sysv
     mkdir -p $out/usr/share/docs
+    mkdir -p $out/share/fake
 
     cp $src/blockcheck.sh $out/bin/blockcheck
 
+    cp $src/files/fake/* $out/share/fake/
+
     substituteInPlace $out/bin/blockcheck \
       --replace-fail '$(cd "$EXEDIR"; pwd)' "$out/usr/share/zapret"
 
