From: "Achmad Fathoni" <fathoni.id@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] questdb: fix missing script
Date: Tue, 11 Mar 2025 08:01:44 +0000
Message-ID: <388915.patch.b9253c1018e8@nixpkgs.nixlore.dev>
In-Reply-To: <388915@nixpkgs.nixlore.dev>
References: <388915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388915/commits/b9253c1018e8bde30f557c11c7575406578809e2
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

questdb needs env.sh & print-hello.sh to start
---
 pkgs/by-name/qu/questdb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qu/questdb/package.nix b/pkgs/by-name/qu/questdb/package.nix
index 2ba052c53195..b56d22324f37 100644
--- a/pkgs/by-name/qu/questdb/package.nix
+++ b/pkgs/by-name/qu/questdb/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin $out/share/java
     cp questdb.sh $out/bin
+    cp env.sh $out/bin
+    cp print-hello.sh $out/bin
     cp questdb.jar $out/share/java
 
     ln -s $out/share/java/questdb.jar $out/bin
