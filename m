From: "Craige McWhirter" <craige@mcwhirter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toxvpn: update bootstrap.json path
Date: Sat, 28 Sep 2024 22:10:29 +0000
Message-ID: <345190.patch.60c3d109ffe0@nixpkgs.nixlore.dev>
In-Reply-To: <345190@nixpkgs.nixlore.dev>
References: <345190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345190/commits/60c3d109ffe080e672f14047c1e7a24896f06186
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly defines the destination file name for `bootstrap.json` in
`postInstall`.
---
 pkgs/tools/networking/toxvpn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/toxvpn/default.nix b/pkgs/tools/networking/toxvpn/default.nix
index 1053dd0154a6..9b5ed37e46df 100644
--- a/pkgs/tools/networking/toxvpn/default.nix
+++ b/pkgs/tools/networking/toxvpn/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DSYSTEMD=1" ];
 
-  postInstall = "cp ${./bootstrap.json} $out/share/toxvpn/";
+  postInstall = "cp ${./bootstrap.json} $out/share/toxvpn/bootstrap.json";
 
   installCheckPhase = "$out/bin/toxvpn -h";
   doInstallCheck = true;
