From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] fix sdk error
Date: Fri, 23 Feb 2024 08:34:38 +0000
Message-ID: <290808.patch.8e1791bb342f@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/8e1791bb342f29f974d3f8704776186433fa3bc6
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/mk-corretto.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 41aa21dc437d..b21b97c6eafa 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -31,7 +31,14 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
 
   nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin [ autoconf which xcbuild ];
 
-  dontConfigure = true;
+  # dontConfigure = true;
+  configurePhase = ''
+    runHook preConfigure
+
+    bash configure --with-xcode-path=$(xcode-select -p)
+
+    runHook postConfigure
+  '';
 
   postPatch = ''
     # The rpm/deb task definitions require a Gradle plugin which we don't
