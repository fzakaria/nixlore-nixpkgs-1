From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] EBTKS: mark broken for darwin
Date: Sun, 21 Jan 2024 15:51:25 +0000
Message-ID: <282627.patch.946eb03bca37@nixpkgs.nixlore.dev>
In-Reply-To: <282627@nixpkgs.nixlore.dev>
References: <282627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282627/commits/946eb03bca370b249a5194a70617c387dce596d2
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/282626
---
 pkgs/development/libraries/science/biology/EBTKS/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/science/biology/EBTKS/default.nix b/pkgs/development/libraries/science/biology/EBTKS/default.nix
index 7a6122fbc8db..e7fd5de84861 100644
--- a/pkgs/development/libraries/science/biology/EBTKS/default.nix
+++ b/pkgs/development/libraries/science/biology/EBTKS/default.nix
@@ -28,5 +28,9 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ bcdarwin ];
     platforms = platforms.unix;
     license   = licenses.free;
+    # Broken for Darwin at 2024-01-21:
+    # error: ISO C++17 does not allow 'register' storage class specifier
+    # Tracking issue: https://github.com/NixOS/nixpkgs/issues/282626
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
