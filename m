From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbao: Build with native go compiler
Date: Sat, 14 Dec 2024 19:29:28 +0000
Message-ID: <365234.patch.caf82104284c@nixpkgs.nixlore.dev>
In-Reply-To: <365234@nixpkgs.nixlore.dev>
References: <365234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365234/commits/caf82104284cd40048f6df1fe2105f68299031e0
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index 6990e97cca54..00c54c7eb5c5 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -27,6 +27,8 @@ buildGoModule rec {
     "bao"
   ];
 
+  CGO_ENABLED = 0;
+
   ldflags = [
     "-s"
     "-w"
