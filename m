From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fastcrw: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:18:34 +0000
Message-ID: <601001.patch.4c8cae771824@nixpkgs.nixlore.dev>
In-Reply-To: <601001@nixpkgs.nixlore.dev>
References: <601001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601001/commits/4c8cae771824f3cbe5b4f851231c2e13a21da1f4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index 5da103a46dc3..11463b7052d3 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -30,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ aws-lc ];
 
+  __darwinAllowLocalNetworking = true;
+
   # The crw-cli journeys drive the built binary against local mock servers, but
   # rustls still refuses to construct a client without a system trust store.
   nativeCheckInputs = [ cacert ];
