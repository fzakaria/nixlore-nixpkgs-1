From: "Gaurang Ingale" <61673439+gaurang-ingale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix: microsoft-edge: msedge-sandbox does not work on the hardened kernel because of incorrect permissions
Date: Mon, 29 Jan 2024 21:35:02 +0000
Message-ID: <284843.patch.a9836ece99b0@nixpkgs.nixlore.dev>
In-Reply-To: <284843@nixpkgs.nixlore.dev>
References: <284843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284843/commits/a9836ece99b03923ccef17868c58bcda8a36a945
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/microsoft-edge/browser.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index 9d3da97fff8c..8646e31fb5bd 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -143,6 +143,8 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/doc
     rm -rf $out/opt/microsoft/${shortName}/cron
 
+    chmod 4755 $out/opt/microsoft/msedge/msedge-sandbox
+
     for icon in '16' '24' '32' '48' '64' '128' '256'
     do
       ${ "icon_source=$out/opt/microsoft/${shortName}/product_logo_\${icon}${iconSuffix}.png" }
