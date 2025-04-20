From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook2x: fix strictDeps for real
Date: Sun, 20 Apr 2025 11:04:44 +0000
Message-ID: <400315.patch.a9d8e520660e@nixpkgs.nixlore.dev>
In-Reply-To: <400315@nixpkgs.nixlore.dev>
References: <400315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400315/commits/a9d8e520660e47c28b80018060a0dfbd706f07d5
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook2x/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
index 52d59e710bc8..e266b8835ee1 100644
--- a/pkgs/by-name/do/docbook2x/package.nix
+++ b/pkgs/by-name/do/docbook2x/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   # writes its output to stdout instead of creating a file.
   patches = [ ./db2x_texixml-to-stdout.patch ];
 
-  strictDpes = true;
+  strictDeps = true;
   nativeBuildInputs = [
     makeWrapper
     perlPackages.perl
