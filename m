From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snips-sh: add NixOS test
Date: Mon, 17 Mar 2025 12:19:05 +0000
Message-ID: <390655.patch.e01a50d5bfd6@nixpkgs.nixlore.dev>
In-Reply-To: <390655@nixpkgs.nixlore.dev>
References: <390655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390655/commits/e01a50d5bfd68874d9b3e2f23f7e2c8bf9097a40
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: NotAShelf <raf@notashelf.dev>
---
 pkgs/by-name/sn/snips-sh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sn/snips-sh/package.nix b/pkgs/by-name/sn/snips-sh/package.nix
index 4058628c9a54..cfbe3ffc2068 100644
--- a/pkgs/by-name/sn/snips-sh/package.nix
+++ b/pkgs/by-name/sn/snips-sh/package.nix
@@ -5,6 +5,7 @@
   sqlite,
   libtensorflow,
   withTensorflow ? false,
+  nixosTests,
 }:
 buildGoModule rec {
   pname = "snips-sh";
@@ -22,6 +23,8 @@ buildGoModule rec {
 
   buildInputs = [ sqlite ] ++ (lib.optional withTensorflow libtensorflow);
 
+  passthru.tests = nixosTests.snips-sh;
+
   meta = {
     description = "Passwordless, anonymous SSH-powered pastebin with a human-friendly TUI and web UI";
     license = lib.licenses.mit;
