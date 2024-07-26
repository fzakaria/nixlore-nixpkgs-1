From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.3.4 -> 5.4.1
Date: Fri, 26 Jul 2024 09:16:24 +0000
Message-ID: <329842.c2252318240@nixpkgs.nixlore.dev>
In-Reply-To: <329842@nixpkgs.nixlore.dev>
References: <329842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329842#issuecomment-2252318240
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the following diff fixes k2pdfopt:

```diff
diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
index 32a0e31a315b..b0a8e5d17742 100644
--- a/pkgs/applications/misc/k2pdfopt/default.nix
+++ b/pkgs/applications/misc/k2pdfopt/default.nix
@@ -142,6 +142,9 @@ in stdenv.mkDerivation rec {
     };
     tesseract_modded = tesseract.override {
       tesseractBase = tesseract.tesseractBase.overrideAttrs ({ patches ? [], ... }: {
+        pname = "tesseract-k2pdfopt";
+        version = tesseract_patch.src.rev;
+        src = tesseract_patch.src;
         patches = patches ++ [ tesseract_patch ];
         # Additional compilation fixes
         postPatch = ''

```
CC @bosu @danielfullmer
