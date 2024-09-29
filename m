From: "pkharvey" <pkharvey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrq: init at 0.3.5
Date: Sun, 29 Sep 2024 00:29:53 +0000
Message-ID: <345123.c2381037175@nixpkgs.nixlore.dev>
In-Reply-To: <345123@nixpkgs.nixlore.dev>
References: <345123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345123#issuecomment-2381037175
X-GitHub-Login: pkharvey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qrq` is working fine, however I have tried to get `qrqscore` to run with perl using the following diff

```
diff --git a/pkgs/by-name/qr/qrq/package.nix b/pkgs/by-name/qr/qrq/package.nix
index 47113716ab8e..83ebcbe8cf2a 100644
--- a/pkgs/by-name/qr/qrq/package.nix
+++ b/pkgs/by-name/qr/qrq/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   ncurses,
+  perl,
   pulseaudio,
 }:
 
@@ -19,6 +20,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     ncurses
+    (perl.withPackages (ps: with ps; [ LWP ]))
     pulseaudio
   ];
```

but the perl script seems to get stuck in a loop and I can't yet work out why.  I'm still working on this.

Also, I learned `gnuplot` enables a feature of the program to graph the scores, so I could include this also.

Best to merge this now and fix in the future.
