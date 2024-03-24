From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nagiosPlugins.check_uptime: 20161112 -> unstable-2016-11-12
Date: Sun, 24 Mar 2024 22:43:57 +0000
Message-ID: <298757.patch.ca12846a5903@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757/commits/ca12846a5903bbb6a413a6ff98c31e678d7d4b83
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/check_uptime/default.nix          | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
index 8b16f38ccdd5..7f6913794d02 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
@@ -6,26 +6,28 @@
 }:
 
 stdenv.mkDerivation {
-  pname = "check_uptime";
-  version = "20161112";
+  pname = "check-uptime";
+  version = "unstable-2016-11-12";
 
   src = fetchFromGitHub {
     owner = "madrisan";
     repo = "nagios-plugins-uptime";
     rev = "51822dacd1d404b3eabf3b4984c64b2475ed6f3b";
-    sha256 = "18q9ibzqn97dsyr9xs3w9mqk80nmmfw3kcjidrdsj542amlsycyk";
+    hash = "sha256-0zOvaVWCFKlbblGyObir1QI0cU186J6y1+0ki/+KCaM=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
   enableParallelBuilding = true;
 
-  postInstall = "ln -sr $out/libexec $out/bin";
+  postInstall = ''
+    ln -sr $out/libexec $out/bin
+  '';
 
   meta = {
     description = "Uptime check plugin for Sensu/Nagios/others";
     homepage = "https://github.com/madrisan/nagios-plugins-uptime";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "check_uptime";
     maintainers = with lib.maintainers; [ peterhoeg ];
   };
