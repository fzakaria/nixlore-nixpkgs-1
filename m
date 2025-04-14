From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adaptivecpp: remove no longer necessary rocmPackages version check
Date: Mon, 14 Apr 2025 15:20:06 +0000
Message-ID: <398593.patch.5880fc5bf12e@nixpkgs.nixlore.dev>
In-Reply-To: <398593@nixpkgs.nixlore.dev>
References: <398593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398593/commits/5880fc5bf12e88e8e1b5ce60a108d0aaa5b4f291
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because now we have ROCm 6.3.3
---
 pkgs/by-name/ad/adaptivecpp/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index 909a4bafc375..5949c7e91f5f 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -167,9 +167,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multi-backend implementation of SYCL for CPUs and GPUs";
     mainProgram = "acpp";
     maintainers = with maintainers; [ yboettcher ];
-    # Broken with current nixpkgs ROCm 6.0.2
-    # Works with updated ROCm, see https://github.com/NixOS/nixpkgs/pull/367695
-    broken = rocmSupport && strings.versionOlder rocmPackages.clr.version "6.3.1";
     license = licenses.bsd2;
   };
 })
