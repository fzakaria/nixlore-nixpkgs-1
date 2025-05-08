From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: mark vulnerable
Date: Thu, 08 May 2025 17:01:17 +0000
Message-ID: <405300.patch.e32e4cbea5d0@nixpkgs.nixlore.dev>
In-Reply-To: <405300@nixpkgs.nixlore.dev>
References: <405300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405300/commits/e32e4cbea5d0013538e4dd50b5bd4249e95fb7fa
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/ladybird/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index cc5f348579b3..186f0d568cc5 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -172,5 +172,8 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "Ladybird";
     # use of undeclared identifier 'NSBezelStyleAccessoryBarAction'
     broken = stdenv.hostPlatform.isDarwin;
+    knownVulnerabilities = [
+      "https://jessie.cafe/posts/pwning-ladybirds-libjs/"
+    ];
   };
 })
