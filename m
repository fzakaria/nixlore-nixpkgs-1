From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: add -Wno-error=format-overflow if isPower
Date: Sun, 21 Jan 2024 14:48:31 +0000
Message-ID: <282607.patch.c882d1ad3dd0@nixpkgs.nixlore.dev>
In-Reply-To: <282607@nixpkgs.nixlore.dev>
References: <282607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282607/commits/c882d1ad3dd01886322529eb7a76138ebbdfee91
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required in order to get the NixOS installer to build again.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 39ec1a6eac17..4877c880a88b 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -707,6 +707,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   ] ++ lib.optionals stdenv.hostPlatform.isMusl [
     "-D__UAPI_DEF_ETHHDR=0"
+  ] ++ lib.optionals stdenv.hostPlatform.isPower [
+    "-Wno-error=format-overflow"
   ]);
 
   doCheck = false; # fails a bunch of tests
