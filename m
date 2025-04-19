From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] coredns: allow local networking in Darwin sandbox
Date: Sat, 19 Apr 2025 16:04:54 +0000
Message-ID: <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
In-Reply-To: <400104@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104/commits/d79499bfffe399887ec1e3a9e7ca6090f9b782d3
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index f2c7e0986f7c..0c8e507656e6 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -95,6 +95,8 @@ buildGoModule (finalAttrs: {
         --replace-fail "TestCorefile1" "SkipCorefile1"
     '';
 
+  __darwinAllowLocalNetworking = true;
+
   postInstall = ''
     installManPage man/*
   '';
