From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jcef: fix jdk at jdk21
Date: Fri, 07 Jun 2024 15:23:34 +0000
Message-ID: <318036.patch.807913cea738@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036/commits/807913cea738695729f0bcdd5809acf23267fdf1
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06af2d5a5767..ba2e1431b620 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31210,7 +31210,9 @@ with pkgs;
     jdk = callPackage ../development/compilers/jetbrains-jdk {
       jdk = jdk21;
     };
-    jcef = callPackage ../development/compilers/jetbrains-jdk/jcef.nix { };
+    jcef = callPackage ../development/compilers/jetbrains-jdk/jcef.nix {
+      jdk = jdk21;
+    };
   });
 
   jmusicbot = callPackage ../applications/audio/jmusicbot { };
