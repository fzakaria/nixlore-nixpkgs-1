From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: don't move binary to bin/localsend
Date: Wed, 22 Nov 2023 18:20:53 +0000
Message-ID: <269253.patch.11eec02a710d@nixpkgs.nixlore.dev>
In-Reply-To: <269253@nixpkgs.nixlore.dev>
References: <269253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269253/commits/11eec02a710d81d6325c26ece439ca5a5522b479
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use localsend_app for gui and keep localsend for cli
---
 pkgs/applications/networking/localsend/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
index 6590000f9e21..47876e83d44d 100644
--- a/pkgs/applications/networking/localsend/default.nix
+++ b/pkgs/applications/networking/localsend/default.nix
@@ -32,7 +32,6 @@ let
     buildInputs = [ libayatana-appindicator ];
 
     postInstall = ''
-      mv $out/bin/localsend_app $out/bin/localsend
       for s in 32 128 256 512; do
         d=$out/share/icons/hicolor/''${s}x''${s}/apps
         mkdir -p $d
