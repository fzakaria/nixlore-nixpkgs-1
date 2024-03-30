From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] chromium: unbreak build by using a newer rustc version
Date: Sat, 30 Mar 2024 21:33:18 +0000
Message-ID: <300325.patch.bad7d0f1faba@nixpkgs.nixlore.dev>
In-Reply-To: <300325@nixpkgs.nixlore.dev>
References: <300325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300325/commits/bad7d0f1fabaa4dd0dc6a97a51fd2ac1efe5d9dd
X-GitHub-Login: florentinl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out, rustc 1.73 is too old for chromium `123.0.6312.58`.

rustc 1.76 from 35efb6aad204a74d11755b94aa0eda405669ee4c matches the
version currently present in unstable, so we opt-into that instead as a
workaround and hope this is the first and last time we need to do this
until 23.11 is EOL.
---
 pkgs/applications/networking/browsers/chromium/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 438e142995ea..0dd1248e6ebc 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -66,6 +66,10 @@ let
         };
       });
       recompressTarball = callPackage ./recompress-tarball.nix { };
+      # nixpkgs stable's rustc points to rustPackages_1_73.rustc, which is too old for chromium.
+      # To work around this we use rustc from rustPackages_1_76, which has been backported from
+      # unstable specifically for chromium.
+      buildPackages = buildPackages // { inherit (buildPackages.rustPackages_1_76) rustc; } ;
     });
 
     browser = callPackage ./browser.nix {
