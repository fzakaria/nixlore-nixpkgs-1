From: "Omar Crespo" <crespomerchano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages: add IPC Cmd
Date: Thu, 27 Feb 2025 07:30:27 +0000
Message-ID: <385490.patch.30d4bd5b53c3@nixpkgs.nixlore.dev>
In-Reply-To: <385490@nixpkgs.nixlore.dev>
References: <385490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385490/commits/30d4bd5b53c319994bc226010d1d1ad2e9335603
X-GitHub-Login: omarcresp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 63c2aad17653..71fc86e84cf7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -13139,6 +13139,19 @@ with self; {
     };
   };
 
+  IPCCmd = buildPerlPackage {
+    pname = "IPC-Cmd";
+    version = "1.04";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/B/BI/BINGOS/IPC-Cmd-1.04.tar.gz";
+      hash = "sha256-0RCg9g41xlchRUIA8NLw+JZVKaKt2WSdH6b0+ezLZDA=";
+    };
+    meta = {
+      description = "A cross platform way of running (interactive) commandline programs";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   IPCConcurrencyLimit = buildPerlPackage {
     pname = "IPC-ConcurrencyLimit";
     version = "0.17";
