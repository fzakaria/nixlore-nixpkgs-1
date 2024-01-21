From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PageEdit: mark broken for x86_64-darwin
Date: Sun, 21 Jan 2024 16:25:05 +0000
Message-ID: <282633.patch.8ce22133e6ee@nixpkgs.nixlore.dev>
In-Reply-To: <282633@nixpkgs.nixlore.dev>
References: <282633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282633/commits/8ce22133e6ee083cf43075787ef934ad3cd30481
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log file: https://hydra.nixos.org/build/246388745/nixlog/1

Tracking issue: https://github.com/NixOS/nixpkgs/issues/282632
---
 pkgs/applications/office/PageEdit/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/office/PageEdit/default.nix b/pkgs/applications/office/PageEdit/default.nix
index 0c98eaac4b37..7ae399c461a1 100644
--- a/pkgs/applications/office/PageEdit/default.nix
+++ b/pkgs/applications/office/PageEdit/default.nix
@@ -32,5 +32,9 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = [ maintainers.pasqui23 ];
     platforms = platforms.all;
+    # Broken for x86_64-darwin at 2024-01-21
+    # Log file: https://hydra.nixos.org/build/246388745/nixlog/1
+    # Tracking issue: https://github.com/NixOS/nixpkgs/issues/282632
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 }
