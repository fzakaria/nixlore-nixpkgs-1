From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipmi: fix build with GCC14
Date: Tue, 24 Dec 2024 13:55:18 +0000
Message-ID: <367923.patch.00a8abb5e1dd@nixpkgs.nixlore.dev>
In-Reply-To: <367923@nixpkgs.nixlore.dev>
References: <367923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367923/commits/00a8abb5e1ddc9438e70245a229941782de0d9d3
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #367702

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Reno Dakota <paparodeo@proton.me>
---
 pkgs/by-name/fr/freeipmi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
index d1a4a16c5366..7c4c0e008650 100644
--- a/pkgs/by-name/fr/freeipmi/package.nix
+++ b/pkgs/by-name/fr/freeipmi/package.nix
@@ -30,6 +30,10 @@ stdenv.mkDerivation rec {
     "ac_cv_file__dev_random=true"
   ];
 
+  # Fix GCC 14 build.
+  # https://savannah.gnu.org/bugs/?65203
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   doCheck = true;
 
   meta = {
