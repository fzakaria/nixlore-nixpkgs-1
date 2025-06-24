From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bink-player: init at 2025.05
Date: Tue, 24 Jun 2025 23:53:02 +0000
Message-ID: <417387.r2955731268@nixpkgs.nixlore.dev>
In-Reply-To: <417387@nixpkgs.nixlore.dev>
References: <417387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417387#pullrequestreview-2955731268
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Refactor `installPhase` to use `install` and install all binaries as is.
- This unfree program only offers amd64 binaries.

``` diff
diff --git a/pkgs/by-name/bi/bink-player/package.nix b/pkgs/by-name/bi/bink-player/package.nix
index 5e752f8cb227..8674de08726e 100644
--- a/pkgs/by-name/bi/bink-player/package.nix
+++ b/pkgs/by-name/bi/bink-player/package.nix
@@ -39,9 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall

-    mkdir -p $out/bin
-    cp ./BinkPlayer64 $out/bin/bink-player
-    chmod +x $out/bin/bink-player
+    install -Dm755 BinkPlayer64 -t $out/bin/
+    install -Dm755 BinkPlayer -t $out/bin/

     runHook postInstall
   '';
@@ -51,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.radgametools.com/bnkmain.htm";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    mainProgram = "bink-player";
+    mainProgram = "BinkPlayer64";
     maintainers = with lib.maintainers; [ nilathedragon ];
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 })

```

As JohnRTitor mentioned: the source fetcher needs to be a permalink of some kind. Otherwise, I recommend emailing sales3 [at] radgametools [dot] com to see if they have a permalink to offer which is better than creating an archive link.
