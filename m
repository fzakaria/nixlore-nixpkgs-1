From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: mark unsupported on static
Date: Sun, 09 Feb 2025 10:22:00 +0000
Message-ID: <380589.patch.fe998d008048@nixpkgs.nixlore.dev>
In-Reply-To: <380589@nixpkgs.nixlore.dev>
References: <380589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380589/commits/fe998d0080488bbc1e0ba97afc947a776dd3860f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p1/p11-kit/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index ecef4be12433..72051381239a 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -95,6 +95,10 @@ stdenv.mkDerivation rec {
       "https://github.com/p11-glue/p11-kit/releases/tag/${version}"
     ];
     platforms = platforms.all;
+    badPlatforms = [
+      # https://github.com/p11-glue/p11-kit/issues/355#issuecomment-778777141
+      lib.systems.inspect.platformPatterns.isStatic
+    ];
     license = licenses.bsd3;
     mainProgram = "p11-kit";
   };
