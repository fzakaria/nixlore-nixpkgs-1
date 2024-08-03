From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.mimeConstruct: add passthru.binlore
Date: Sat, 03 Aug 2024 23:39:15 +0000
Message-ID: <332103.patch.9c3540c0ed9c@nixpkgs.nixlore.dev>
In-Reply-To: <332103@nixpkgs.nixlore.dev>
References: <332103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332103/commits/9c3540c0ed9ceed7ade932a0856e7d362609e427
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider this Nix expression:

  let
    pkgs = import /path/to/nixpkgs { };
  in

  pkgs.resholve.writeScript "mime-construct-binlore-test" {
    inputs = [ pkgs.perlPackages.mimeConstruct ];
    interpreter = "${pkgs.lib.getExe pkgs.bash}";
  } ''
    mime-construct --version
  ''

Before this change, that expression would fail to build because resholve
thought that mime-construct might be able to execute its arguments. This
commit fixes that problem.
---
 pkgs/top-level/perl-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 56bfd093fdd4..adf403e6be0b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15794,6 +15794,11 @@ with self; {
       description = "Construct and optionally mail MIME messages";
       license = with lib.licenses; [ gpl2Plus ];
     };
+    # Nothing in mime-construct --help or mime-construct’s man page mentions
+    # anything about mime-construct executing its arguments.
+    passthru.binlore.out = pkgs.binlore.synthesize self.perlPackages.mimeConstruct ''
+      execer cannot bin/mime-construct
+    '';
   };
 
   MIMEEncWords = buildPerlPackage {
