From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rabbitmq-java-client: drop
Date: Tue, 18 Mar 2025 22:25:54 +0000
Message-ID: <391100.patch.132b7096ae66@nixpkgs.nixlore.dev>
In-Reply-To: <391100@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100/commits/132b7096ae66409579614eed7cdb57a1f8b8b99d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rabbitmq-java-client/default.nix          | 52 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/libraries/rabbitmq-java-client/default.nix

diff --git a/pkgs/development/libraries/rabbitmq-java-client/default.nix b/pkgs/development/libraries/rabbitmq-java-client/default.nix
deleted file mode 100644
index ad21dff6609b..000000000000
--- a/pkgs/development/libraries/rabbitmq-java-client/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  ant,
-  jdk,
-  jre,
-  python2,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rabbitmq-java-client";
-  version = "3.3.4";
-
-  src = fetchurl {
-    url = "https://www.rabbitmq.com/releases/rabbitmq-java-client/v${version}/rabbitmq-java-client-${version}.tar.gz";
-    sha256 = "03kspkgzzjsbq6f8yl2zj5m30qwgxv3l58hrbf6gcgxb5rpfk6sh";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    ant
-    jdk
-    python2
-  ];
-
-  buildPhase = "ant dist";
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/java
-    cp build/lib/*.jar lib/*.jar $out/share/java
-
-    # There is a script in the source archive, but ours is cleaner
-    makeWrapper ${jre}/bin/java $out/bin/PerfTest \
-      --add-flags "-Djava.awt.headless=true -cp $out/share/java/\* com.rabbitmq.examples.PerfTest"
-  '';
-
-  meta = with lib; {
-    description = "RabbitMQ Java client library which allows Java code to interface to AMQP servers";
-    homepage = "https://www.rabbitmq.com/java-client.html";
-    sourceProvenance = with sourceTypes; [
-      fromSource
-      binaryBytecode # source bundles dependencies as jars
-    ];
-    license = with licenses; [
-      mpl11
-      gpl2
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index abceacfc1ba5..56892aa2bb79 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1485,6 +1485,7 @@ mapAliases {
 
   ### R ###
 
+  rabbitmq-java-client = throw "rabbitmq-java-client has been removed due to its dependency on Python2 and a lack of maintenance within the nixpkgs tree"; # Added 2025-03-29
   rabbitvcs = throw "rabbitvcs has been removed from nixpkgs, because it was broken"; # Added 2024-07-15
   racket_7_9 = throw "Racket 7.9 has been removed because it is insecure. Consider using 'racket' instead."; # Added 2024-12-06
   radare2-cutter = throw "'radare2-cutter' has been renamed to/replaced by 'cutter'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36103fab41ce..7fd4feddd8c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11086,11 +11086,6 @@ with pkgs;
 
   qv2ray = libsForQt5.callPackage ../applications/networking/qv2ray { };
 
-  rabbitmq-java-client = callPackage ../development/libraries/rabbitmq-java-client {
-    jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-    jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-
   readline = readline82;
 
   readline70 = callPackage ../development/libraries/readline/7.0.nix { };
