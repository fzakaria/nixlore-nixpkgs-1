From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] discord-sh: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:25:47 +0000
Message-ID: <601264.patch.85918ece3097@nixpkgs.nixlore.dev>
In-Reply-To: <601264@nixpkgs.nixlore.dev>
References: <601264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601264/commits/85918ece30971d506cb27e637d3559cc922f577b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord-sh/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/di/discord-sh/package.nix b/pkgs/by-name/di/discord-sh/package.nix
index 464f25e1b3f4..522b6a4911c1 100644
--- a/pkgs/by-name/di/discord-sh/package.nix
+++ b/pkgs/by-name/di/discord-sh/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   curl,
   jq,
@@ -31,8 +32,15 @@ stdenvNoCC.mkDerivation rec {
       --replace 'thisdir="$(cd "$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")" && pwd)"' 'thisdir="$(pwd)"'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of bin/discord.sh
+  ];
+
   doInstallCheck = true;
 
   installCheckPhase = ''
