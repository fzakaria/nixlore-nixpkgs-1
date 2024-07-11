From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: only update after official release
Date: Thu, 11 Jul 2024 17:25:55 +0000
Message-ID: <326355.patch.61be8d2f6491@nixpkgs.nixlore.dev>
In-Reply-To: <326355@nixpkgs.nixlore.dev>
References: <326355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326355/commits/61be8d2f64919f8f7c05122d5ecf1c59b0c305f4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nextcloud-client/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index 88e53389598a..5c0cdf4455a8 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -26,6 +26,9 @@
 
 stdenv.mkDerivation rec {
   pname = "nextcloud-client";
+  # make sure an official release has been published on
+  # https://github.com/nextcloud-releases/desktop/releases and re-check the
+  # hash afterwards
   version = "3.13.2";
 
   outputs = [ "out" "dev" ];
