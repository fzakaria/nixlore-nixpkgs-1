From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: disable tesseract support
Date: Wed, 15 Jan 2025 18:08:55 +0000
Message-ID: <369368.r2553551355@nixpkgs.nixlore.dev>
In-Reply-To: <369368@nixpkgs.nixlore.dev>
References: <369368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369368#pullrequestreview-2553551355
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for fixing the issue that I ran into!

Your first commit (48153930b86ccd37b0b31fa6002ace688d94c772) looks good.

You should not comment out all of that code in your second commit.
I cleaned that up a bit at https://github.com/NixOS/nixpkgs/commit/5fde3e12446853966124d79b42e75e0d5f01caf2, which replaces your second commit.

Feel free to just cherry-pick that commit or make the changes yourself.

I also think the following is better than having two independent flags, like in your second commit, assuming `tesseract` needs `leptonica`, but I'd be happy to here other opinions on that.

```diff
@@ -225,10 +227,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional enableMuPDF mupdf_modded
     ++ lib.optional enableDJVU djvulibre
     ++ lib.optional enableGOCR gocr
-    ++ lib.optionals enableTesseract [
-      leptonica_modded
-      tesseract_modded
-    ];
+    ++ lib.optional enableTesseract tesseract_modded
+    ++ lib.optional (enableLeptonica || enableTesseract) leptonica_modded;

   dontUseCmakeBuildDir = true;
  ```
