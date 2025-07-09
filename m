From: "Rintaro Okamura" <rintaro.okamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Wed, 09 Jul 2025 10:53:17 +0000
Message-ID: <423747.patch.9173f50b350a@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747/commits/9173f50b350ab3df895eaf75aa6a4da8fffa10bf
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Rintaro Okamura <rintaro.okamura@gmail.com>
---
 pkgs/by-name/op/open-policy-agent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 85afcd84b7e9..fbdd2f01cb53 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -75,6 +75,7 @@ buildGoModule (finalAttrs: {
     # remove tests that have "too many open files"/"no space left on device" issues on darwin in hydra
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       rm v1/server/server_test.go
+      rm v1/server/server_bench_test.go
     '';
 
   postInstall = ''
