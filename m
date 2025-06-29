From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Sun, 29 Jun 2025 00:13:34 +0000
Message-ID: <420887.c3016176389@nixpkgs.nixlore.dev>
In-Reply-To: <420887@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#issuecomment-3016176389
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside (out of scope of this PR), I also tried adding a small test:
```diff
diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
index b33fd0fcfc..7e892303e5 100644
--- a/pkgs/by-name/un/unicode-paracode/package.nix
+++ b/pkgs/by-name/un/unicode-paracode/package.nix
@@ -35,6 +35,16 @@
     installManPage paracode.1 unicode.1
   '';
 
+  checkPhase = ''
+    runHook preCheck
+
+    $out/bin/unicode --help
+    echo Testing: $out/bin/unicode --brief z
+    diff <($out/bin/unicode --brief z) <(echo z U+007A LATIN SMALL LETTER Z)
+
+    runHook postCheck
+  '';
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
```
Unfortunately, it fails because `unicode` cannot find `$ucdtxt` inside the `checkPhase` environment. (This doesn't seem to be a problem for the runtime environment. **Update:** I was mistaken here; there was a problem during runtime as well, see https://github.com/NixOS/nixpkgs/pull/420887#issuecomment-3017359206). I tried a few things, but couldn't figure out how to make it find the file. The error is along the lines of:
```
...
       > Testing: /nix/store/ll3h2abnfvg4s93si26ckcbngrwslj2i-unicode-3.2-1/bin/unicode --brief z
       > 1,9d0
       > <
       > < Cannot find UnicodeData.txt, please place it into
       > < /usr/share/unidata/UnicodeData.txt,
       > < /nix/store/zb9gj5w7xmc78bx5hm687yy28ijn9852-UnicodeData.txt, ~/.unicode/ or current
       > < working directory (optionally you can gzip, bzip2 or xz it).
       > < Without the file, searching will be much slower, using internal version 15.1.0
       > <
       > < You can donwload the file from http://www.unicode.org/Public/16.0.0/ucd/UnicodeData.txt (or replace 16.0.0 with current Unicode version); or run /nix/store/ll3h2abnfvg4s93si26ckcbngrwslj2i-unicode-3.2-1/bin/unicode --download
       > <
```
where `/nix/store/zb9gj5w7xmc78bx5hm687yy28ijn9852-UnicodeData.txt` is the correct path to the file.
