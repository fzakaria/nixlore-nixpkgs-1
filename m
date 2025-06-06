From: "iivusly" <52052910+iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xld: fix updateScript xmlstarlet xPath
Date: Fri, 06 Jun 2025 17:26:18 +0000
Message-ID: <414557.patch.3a985fd74f8c@nixpkgs.nixlore.dev>
In-Reply-To: <414557@nixpkgs.nixlore.dev>
References: <414557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414557/commits/3a985fd74f8c6174b248e7770785481cc2fca13d
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xld/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xl/xld/package.nix b/pkgs/by-name/xl/xld/package.nix
index e8469d896299..15f7f282dee1 100644
--- a/pkgs/by-name/xl/xld/package.nix
+++ b/pkgs/by-name/xl/xld/package.nix
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ];
     text = ''
       url=$(curl --silent "https://svn.code.sf.net/p/xld/code/appcast/xld-appcast_e.xml")
-      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
+      version=$(echo "$url" | xmlstarlet sel -t -v "//enclosure/@sparkle:shortVersionString")
       update-source-version xld "$version" --file=./pkgs/by-name/xl/xld/package.nix
     '';
   });
