From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] adaptivecpp: replace lib.versionAtLeast with strings.versionOlder
Date: Sun, 01 Dec 2024 22:22:59 +0000
Message-ID: <360893.patch.0082f713701f@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/0082f713701f408e0d49d3c67b512bf0bdef6cd5
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adaptivecpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index cda766788f25..de767983e980 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multi-backend implementation of SYCL for CPUs and GPUs";
     mainProgram = "acpp";
     maintainers = with maintainers; [ yboettcher ];
-    broken = rocmSupport && !(lib.versionAtLeast rocmPackages.clr.version "6.3.1");
+    broken = rocmSupport && strings.versionOlder rocmPackages.clr.version "6.3.1";
     license = licenses.bsd2;
   };
 })
