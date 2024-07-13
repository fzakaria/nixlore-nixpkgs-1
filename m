From: "Smaug123" <3138005+Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certdump: mark broken on aarch64-darwin
Date: Sat, 13 Jul 2024 21:39:41 +0000
Message-ID: <326931.patch.7360a278bc23@nixpkgs.nixlore.dev>
In-Reply-To: <326931@nixpkgs.nixlore.dev>
References: <326931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326931/commits/7360a278bc231f81e0b421918ae2da7d942b5533
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/certdump/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/certdump/default.nix b/pkgs/tools/security/certdump/default.nix
index 789f4fd57370..8615fda62b49 100644
--- a/pkgs/tools/security/certdump/default.nix
+++ b/pkgs/tools/security/certdump/default.nix
@@ -2,7 +2,7 @@
 , buildDotnetModule
 , fetchFromGitHub
 , dotnetCorePackages
-, callPackage
+, stdenv
 }:
 
 buildDotnetModule rec {
@@ -40,5 +40,7 @@ buildDotnetModule rec {
     '';
     license = licenses.asl20;
     maintainers = [ maintainers.baloo ];
+    # net5 has no osx-arm64 target available
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }
