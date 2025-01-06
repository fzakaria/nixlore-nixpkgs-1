From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: fix cross
Date: Mon, 06 Jan 2025 20:14:04 +0000
Message-ID: <371542.patch.5e98eb8163ae@nixpkgs.nixlore.dev>
In-Reply-To: <371542@nixpkgs.nixlore.dev>
References: <371542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371542/commits/5e98eb8163aec1b26d9ec8bfc430db3eec383b05
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgpg-error is both buildInput iand nativeBuildInput

Change-Id: Iec2f19ee770fb66aedaa444c16ebf3091b04bcef
---
 pkgs/tools/security/gnupg/24.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 8c340f3b3206..79bb6a5e6a33 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     texinfo
+    libgpg-error
   ];
   buildInputs =
     [
