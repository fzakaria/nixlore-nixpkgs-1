From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snips-sh: link nixos test
Date: Wed, 08 Jan 2025 04:46:27 +0000
Message-ID: <372029.patch.834edf5115eb@nixpkgs.nixlore.dev>
In-Reply-To: <372029@nixpkgs.nixlore.dev>
References: <372029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372029/commits/834edf5115eb3cc4204462836b81261d4768a57b
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snips-sh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sn/snips-sh/package.nix b/pkgs/by-name/sn/snips-sh/package.nix
index 93931e2bc4e7..0ecf744e4d07 100644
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
     description = "passwordless, anonymous SSH-powered pastebin with a human-friendly TUI and web UI";
     license = lib.licenses.mit;
