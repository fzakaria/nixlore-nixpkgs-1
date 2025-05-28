From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Wed, 28 May 2025 23:48:03 +0000
Message-ID: <408461.c2917858279@nixpkgs.nixlore.dev>
In-Reply-To: <408461@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#issuecomment-2917858279
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also we'll need to remove this extraneous line. The digits are already installed into `$out/lib`

```patch
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index 36a1c8920b82..5a42536fb441 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 "Read Me.txt" -t "$out"/share/doc/y-cruncher/
     install -Dm644 "Username.txt" -t "$out"/share/doc/y-cruncher/
     install -Dm644 Binaries/*.txt -t "$out"/share/doc/y-cruncher/
-    install -Dm644 Binaries/Digits/*.txt -t "$out"/share/doc/y-cruncher/
     install -Dm644 Custom\ Formulas/#README.txt -t "$out"/share/doc/y-cruncher/
 
     runHook postInstall
```
