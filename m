From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flac: disable trivialautovarinit hardening flag
Date: Fri, 11 Apr 2025 22:42:44 +0000
Message-ID: <398027.patch.4c882a4400ff@nixpkgs.nixlore.dev>
In-Reply-To: <398027@nixpkgs.nixlore.dev>
References: <398027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398027/commits/4c882a4400ffc6cecaabb322e101a9136a5c609c
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes a test failure
---
 pkgs/by-name/fl/flac/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index aea4cc4378e2..b18356487e8d 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-bFjmnNIjSPRBuGEJK4JeWR0Lgi4QbebrDuTQXScgW3A=";
   };
 
+  hardeningDisable = [ "trivialautovarinit" ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
