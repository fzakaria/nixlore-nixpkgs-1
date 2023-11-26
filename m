From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certinfo: use vendorHash to fix evaluation
Date: Sun, 26 Nov 2023 16:36:12 +0000
Message-ID: <270189.patch.b48c37f3e1ba@nixpkgs.nixlore.dev>
In-Reply-To: <270189@nixpkgs.nixlore.dev>
References: <270189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270189/commits/b48c37f3e1ba72ce20b69f569b514494ea7cc7c2
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vendorSha256 is deprecated [1]

[1] https://github.com/NixOS/nixpkgs/pull/259999
---
 pkgs/tools/security/certinfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/certinfo/default.nix b/pkgs/tools/security/certinfo/default.nix
index 40a71a11da2e..e0d2a3998a25 100644
--- a/pkgs/tools/security/certinfo/default.nix
+++ b/pkgs/tools/security/certinfo/default.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
     ++ lib.optionals stdenv.isLinux [ libX11 ]
     ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
 
-  vendorSha256 = null;
+  vendorHash = null;
 
   meta = with lib; {
     description = "Print x509 certificate info";
