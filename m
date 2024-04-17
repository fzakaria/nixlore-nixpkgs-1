From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bite: break on x86_64-darwin
Date: Wed, 17 Apr 2024 16:17:08 +0000
Message-ID: <304829.patch.1601b06d6305@nixpkgs.nixlore.dev>
In-Reply-To: <304829@nixpkgs.nixlore.dev>
References: <304829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304829/commits/1601b06d6305213ad1d572833dc786549868a251
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bite/package.nix b/pkgs/by-name/bi/bite/package.nix
index f0cc9e84cf3a..de072e33d470 100644
--- a/pkgs/by-name/bi/bite/package.nix
+++ b/pkgs/by-name/bi/bite/package.nix
@@ -105,5 +105,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [vinnymeller];
     mainProgram = "bite";
+    broken = stdenv.isDarwin && stdenv.isx86_64;
   };
 }
