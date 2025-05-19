From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipmitool: fix IANA registry warnings
Date: Mon, 19 May 2025 23:14:23 +0000
Message-ID: <408891.patch.6d85cc6c1cf2@nixpkgs.nixlore.dev>
In-Reply-To: <408891@nixpkgs.nixlore.dev>
References: <408891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408891/commits/6d85cc6c1cf22d7668c665b0cccb01fa4fff83c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmitool/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ip/ipmitool/package.nix b/pkgs/by-name/ip/ipmitool/package.nix
index 9a4e2b2cb1ce..565b815874fa 100644
--- a/pkgs/by-name/ip/ipmitool/package.nix
+++ b/pkgs/by-name/ip/ipmitool/package.nix
@@ -37,12 +37,13 @@ stdenv.mkDerivation {
     readline
   ];
 
-  postPatch = ''
-    cp ${iana-enterprise-numbers} enterprise-numbers
-  '';
-
   configureFlags = [ "--disable-registry-download" ];
 
+  postInstall = ''
+    # Install to path reported in configure as "Set IANA PEN dictionary search path to ..."
+    install -Dm444 ${iana-enterprise-numbers} $out/share/misc/enterprise-numbers
+  '';
+
   meta = {
     description = "Command-line interface to IPMI-enabled devices";
     mainProgram = "ipmitool";
