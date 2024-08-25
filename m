From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armitage: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 15:29:04 +0000
Message-ID: <337270.patch.31ae1b3e04aa@nixpkgs.nixlore.dev>
In-Reply-To: <337270@nixpkgs.nixlore.dev>
References: <337270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337270/commits/31ae1b3e04aa47e7be889b5dad75ada5c4e52d3e
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armitage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/armitage/package.nix b/pkgs/by-name/ar/armitage/package.nix
index ef2b5c3101c7..411d503728b5 100644
--- a/pkgs/by-name/ar/armitage/package.nix
+++ b/pkgs/by-name/ar/armitage/package.nix
@@ -87,13 +87,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 dist/unix/armitage $out/bin/armitage
     substituteInPlace $out/bin/armitage \
-      --replace "armitage.jar" "$JAR"
+      --replace-fail "armitage.jar" "$JAR"
     wrapProgram $out/bin/armitage \
       --prefix PATH : "${lib.makeBinPath [ jdk11 metasploit ]}"
 
     install -Dm755 dist/unix/teamserver $out/bin/teamserver
     substituteInPlace $out/bin/teamserver \
-      --replace "armitage.jar" "$JAR"
+      --replace-fail "armitage.jar" "$JAR"
     wrapProgram $out/bin/teamserver \
       --prefix PATH : "${lib.makeBinPath [ jdk11 metasploit ]}"
 
