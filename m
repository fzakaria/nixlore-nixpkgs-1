From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpc: darwin build fix
Date: Thu, 14 Nov 2024 18:30:14 +0000
Message-ID: <355960.patch.2d343302d56e@nixpkgs.nixlore.dev>
In-Reply-To: <355960@nixpkgs.nixlore.dev>
References: <355960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355960/commits/2d343302d56e3a3e96ab41f353af944f31eb5c83
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpc/package.nix b/pkgs/by-name/mp/mpc/package.nix
index 2d1976123167..384f05f75c8e 100644
--- a/pkgs/by-name/mp/mpc/package.nix
+++ b/pkgs/by-name/mp/mpc/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.sphinx
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { NIX_LDFLAGS = "-liconv"; };
+
   postInstall = ''
     installShellCompletion --cmd mpc --bash $out/share/doc/mpc/contrib/mpc-completion.bash
   '';
