From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apcupsd: enable parallel builds
Date: Fri, 07 Mar 2025 21:23:34 +0000
Message-ID: <388046.patch.4911b3fb06c8@nixpkgs.nixlore.dev>
In-Reply-To: <388046@nixpkgs.nixlore.dev>
References: <388046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388046/commits/4911b3fb06c87a96ce95804b6ab5baf329856e22
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/ap/apcupsd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apcupsd/package.nix b/pkgs/by-name/ap/apcupsd/package.nix
index 1b1920cddce8..6f9a57072da8 100644
--- a/pkgs/by-name/ap/apcupsd/package.nix
+++ b/pkgs/by-name/ap/apcupsd/package.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation rec {
       "--with-cgi-bin=${placeholder "out"}/libexec/cgi-bin"
     ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     for file in "$out"/etc/apcupsd/*; do
         sed -i -e 's|^WALL=.*|WALL="${wall}/bin/wall"|g' \
