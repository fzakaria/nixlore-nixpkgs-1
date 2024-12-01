From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] adaptivecpp: add comment about broken status for ROCm
Date: Sun, 01 Dec 2024 22:23:00 +0000
Message-ID: <360893.patch.b0228141998d@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/b0228141998dc83c5609b418e7ac232faea0c8e0
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adaptivecpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index de767983e980..f84bbdca6535 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -162,6 +162,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multi-backend implementation of SYCL for CPUs and GPUs";
     mainProgram = "acpp";
     maintainers = with maintainers; [ yboettcher ];
+    # Broken with current nixpkgs ROCm 6.0.2
+    # Works with updated ROCm, see https://github.com/NixOS/nixpkgs/pull/367695
     broken = rocmSupport && strings.versionOlder rocmPackages.clr.version "6.3.1";
     license = licenses.bsd2;
   };
