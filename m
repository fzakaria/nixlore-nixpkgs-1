From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mommy: 1.2.3 -> 1.2.4
Date: Tue, 07 Nov 2023 16:35:48 +0000
Message-ID: <266090.patch.d2d48931f17d@nixpkgs.nixlore.dev>
In-Reply-To: <266090@nixpkgs.nixlore.dev>
References: <266090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266090/commits/d2d48931f17dc2fdd3f43001b2875ada5b893b2d
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mommy/default.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
index ae04e92c630b..24e83eef6d09 100644
--- a/pkgs/tools/misc/mommy/default.nix
+++ b/pkgs/tools/misc/mommy/default.nix
@@ -23,28 +23,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mommy";
-  version = "1.2.3";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "FWDekker";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-LT21MJg2rF84o2rWKguEP4UUOOu27nNGls95sBYgICw=";
+    hash = "sha256-SqWhbhQeRUO0cD9Fv/nwKjTI3F0Sg2VhFZtrbyA9Wb4=";
   };
 
-  patches = [
-    # 🫣 mommy finds your config with an environment variable now~
-    (fetchpatch {
-      url = "https://github.com/FWDekker/mommy/commit/d5785521fe2ce9ec832dbfe20abc483545b1df97.patch";
-      hash = "sha256-GacUjQyvvwRRYKIHHTTAL0mQSPMZbbxacqilBaw807Y=";
-    })
-    # 💜 mommy follows the XDG base directory specification now~
-    (fetchpatch {
-      url = "https://github.com/FWDekker/mommy/commit/71806bc0ace2822ac32dc8dd5bb0b0881d849982.patch";
-      hash = "sha256-Znq3VOgYI7a13Fqyz9nevtrvn7S5Jb2uBc78D0BG8rY=";
-    })
-  ];
-
   nativeBuildInputs = [ makeWrapper ];
   nativeCheckInputs = [ shellspec ];
   installFlags = [ "prefix=$(out)" ];
