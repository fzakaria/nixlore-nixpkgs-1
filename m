From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fio: fix static build
Date: Thu, 20 Mar 2025 07:48:49 +0000
Message-ID: <391503.patch.6d04c787166e@nixpkgs.nixlore.dev>
In-Reply-To: <391503@nixpkgs.nixlore.dev>
References: <391503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391503/commits/6d04c787166eb177061e70f40e7fae804adb9835
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index 02ac0e185975..5f6110b64722 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
   # We use $CC instead.
   configurePlatforms = [ ];
 
+  dontAddStaticConfigureFlags = true;
+
   nativeBuildInputs = [
     makeWrapper
     python3.pkgs.wrapPython
