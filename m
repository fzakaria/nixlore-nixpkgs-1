From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] util-linuxMinimal: build without pam and shadow
Date: Tue, 28 Jan 2025 01:10:04 +0000
Message-ID: <377458.patch.efb7d4f32774@nixpkgs.nixlore.dev>
In-Reply-To: <377458@nixpkgs.nixlore.dev>
References: <377458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377458/commits/efb7d4f32774bad72e9f31e205cbf5efc9c4b28b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These depend on python via audit preventing the use of libuuid from
util-linux in python builds.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f2de6a7b18d..cdcabbf17d86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12502,6 +12502,8 @@ with pkgs;
   util-linuxMinimal = util-linux.override {
     nlsSupport = false;
     ncursesSupport = false;
+    pamSupport = false;
+    shadowSupport = false;
     systemdSupport = false;
     translateManpages = false;
   };
