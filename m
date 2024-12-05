From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apacheHttpdPackages.mod_dnssd: fix cross compilation
Date: Thu, 05 Dec 2024 12:46:13 +0000
Message-ID: <362066.patch.8352beba6751@nixpkgs.nixlore.dev>
In-Reply-To: <362066@nixpkgs.nixlore.dev>
References: <362066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362066/commits/8352beba6751169e8b11f987a06381adfd6eb065
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_dnssd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
index fd310504f3cc..9ba13e9e13f5 100644
--- a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
@@ -9,7 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "2cd171d76eba398f03c1d5bcc468a1756f4801cd8ed5bd065086e4374997c5aa";
   };
 
-  configureFlags = [ "--disable-lynx" ];
+  configureFlags = [
+    "--disable-lynx"
+    "--with-apxs=${lib.getDev apacheHttpd}/bin"
+  ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ apacheHttpd avahi apr ];
