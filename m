From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] fizz: set `__darwinAllowLocalNetworking`
Date: Tue, 19 Nov 2024 15:13:47 +0000
Message-ID: <357299.patch.be5743a67374@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/be5743a673749f36ae897736992bb36fb07c2b05
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f4e898d0a359a2847aff3145bb81a8d4147f245)
---
 pkgs/by-name/fi/fizz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 85511fdf9853..df5ffa289a31 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   preCheck =
