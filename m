From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] retroarch: define it using wrapRetroArch instead retroarch-bare.wrapper
Date: Sun, 25 Aug 2024 21:14:21 +0000
Message-ID: <337340.patch.60d1565d29c9@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340/commits/60d1565d29c9751be1b53d89450da48d349e6d27
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5acdd543e50..2014e774b4bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1456,7 +1456,7 @@ with pkgs;
 
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/libretro { });
 
-  retroarch = retroarch-bare.wrapper { };
+  retroarch = wrapRetroArch { };
 
   # includes only cores for platform with free licenses
   retroarch-free = retroarch.withCores (
