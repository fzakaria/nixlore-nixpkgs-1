From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@nitor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] microsoft-identity-broker: add -Djava.net.useSystemProxies=true
Date: Sun, 01 Jun 2025 20:00:24 +0000
Message-ID: <413017.patch.93d8438cf273@nixpkgs.nixlore.dev>
In-Reply-To: <413017@nixpkgs.nixlore.dev>
References: <413017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413017/commits/93d8438cf27302b6796dc180d2b4a8ccec521a28
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Soveu <soveu@users.noreply.github.com>
---
 pkgs/by-name/mi/microsoft-identity-broker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
index ebbdba62b6ae..ac38570b14c7 100644
--- a/pkgs/by-name/mi/microsoft-identity-broker/package.nix
+++ b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
       --add-flags "-classpath $classpath" \
       --add-flags "-Xmx256m -Xss256k -XX:+UseParallelGC -XX:ParallelGCThreads=1" \
       --add-flags "-verbose" \
+      --add-flags "-Djava.net.useSystemProxies=true" \
       --add-flags "com.microsoft.identity.broker.service.IdentityBrokerService"
 
     makeWrapper ${openjdk11}/bin/java $out/bin/microsoft-identity-device-broker \
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
       --add-flags "-classpath $classpath" \
       --add-flags "-Xmx256m -Xss256k -XX:+UseParallelGC -XX:ParallelGCThreads=1" \
       --add-flags "-verbose" \
+      --add-flags "-Djava.net.useSystemProxies=true" \
       --add-flags "com.microsoft.identity.broker.service.DeviceBrokerService"
 
     runHook postInstall
