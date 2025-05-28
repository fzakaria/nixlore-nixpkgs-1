From: "Tsung-Ju Chiang" <71379180+tsung-ju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agda.withPackages: allow installing Agda without GHC using `ghc = null;`
Date: Wed, 28 May 2025 07:28:32 +0000
Message-ID: <411666.patch.17501d776b9a@nixpkgs.nixlore.dev>
In-Reply-To: <411666@nixpkgs.nixlore.dev>
References: <411666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411666/commits/17501d776b9af5a30f4dba37fb9c34a60a44bebb
X-GitHub-Login: tsung-ju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/agda.section.md | 2 ++
 pkgs/build-support/agda/default.nix      | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 6b9e577f8119..d5a1c6ef08a3 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -121,6 +121,8 @@ agda.withPackages {
 }
 ```
 
+To install Agda without GHC, use `ghc = null;`.
+
 ## Writing Agda packages {#writing-agda-packages}
 
 To write a nix derivation for an Agda library, first check that the library has a `*.agda-lib` file.
diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 957b423c31f6..45fa66ad4587 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -66,7 +66,7 @@ let
       ''
         mkdir -p $out/bin
         makeWrapper ${Agda.bin}/bin/agda $out/bin/agda \
-          --add-flags "--with-compiler=${ghc}/bin/ghc" \
+          ${lib.optionalString (ghc != null) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
           --add-flags "--library-file=${library-file}"
         ln -s ${Agda.bin}/bin/agda-mode $out/bin/agda-mode
       '';
