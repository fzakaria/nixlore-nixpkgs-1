From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter: unbreak on gcc 14, modernize
Date: Tue, 08 Apr 2025 11:28:20 +0000
Message-ID: <396975.c2786124560@nixpkgs.nixlore.dev>
In-Reply-To: <396975@nixpkgs.nixlore.dev>
References: <396975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396975#issuecomment-2786124560
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could modernize some more while we are here.
```diff
diff --git a/pkgs/by-name/un/unclutter/package.nix b/pkgs/by-name/un/unclutter/package.nix
index 6d2193e42d7e..a69a1bff8c4e 100644
--- a/pkgs/by-name/un/unclutter/package.nix
+++ b/pkgs/by-name/un/unclutter/package.nix
@@ -17,11 +17,17 @@ stdenv.mkDerivation rec {

   buildFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

-  installPhase = ''
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "BINDIR=${placeholder "out"}/bin"
+    "MANPATH=${placeholder "out"}/share/man"
+    "PREFIX="
+  ];
+  installTargets = [ "install" "install.man" ];
+
+  preInstall = ''
     mkdir -pv "$out/bin"
     mkdir -pv "$out/share/man/man1"
-    make DESTDIR="$out" BINDIR="$out/bin" PREFIX="" install
-    make DESTDIR="$out" MANPATH="$out/share/man" PREFIX="" install.man
   '';

   meta = with lib; {
```
`preInstall` could perhaps be removed too, did not test.
