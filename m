From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] coredns: allow local networking in Darwin sandbox
Date: Thu, 12 Jun 2025 00:52:29 +0000
Message-ID: <416006.patch.21295b6481df@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006/commits/21295b6481dfc86db0378cc29b6c91a8296797e7
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index e7aa030d1970..ee9e3f95f7c1 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -116,6 +116,8 @@ buildGoModule (finalAttrs: {
         --replace-fail "TestCorefile1" "SkipCorefile1"
     '';
 
+  __darwinAllowLocalNetworking = true;
+
   postInstall = ''
     installManPage man/*
   '';
