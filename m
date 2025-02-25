From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmic-wallpapers: fix updateScript
Date: Tue, 25 Feb 2025 17:58:27 +0000
Message-ID: <385072.patch.bc21c61fa335@nixpkgs.nixlore.dev>
In-Reply-To: <385072@nixpkgs.nixlore.dev>
References: <385072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385072/commits/bc21c61fa3356c2d24e0109e9159b991ff69c27a
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-wallpapers/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
index bc861d7c0dde..ff2a28dad520 100644
--- a/pkgs/by-name/co/cosmic-wallpapers/package.nix
+++ b/pkgs/by-name/co/cosmic-wallpapers/package.nix
@@ -30,6 +30,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
+      "--version"
+      "unstable"
       "--version-regex"
       "epoch-(.*)"
     ];
