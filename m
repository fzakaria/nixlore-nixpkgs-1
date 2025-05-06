From: "Thomas Nixon" <tom@tomn.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: fix empty documentation chunks in OTP 26
Date: Tue, 06 May 2025 15:05:23 +0000
Message-ID: <404664.patch.d30e6a0879e0@nixpkgs.nixlore.dev>
In-Reply-To: <404664@nixpkgs.nixlore.dev>
References: <404664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404664/commits/d30e6a0879e09dd39c76d0682374f45f941f08eb
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, chunks are present but empty. Later versions do not seem
to be affected.

issue introduced in 284bdce430562a8e7a271d03fcc122cc4d72d498
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index c5e5cf18eed5..1943a92bbd6b 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -129,8 +129,8 @@ stdenv.mkDerivation (
     ];
 
     env = {
-      # only build shell/IDE docs and man pages
-      DOC_TARGETS = "chunks man";
+      # only build man pages and shell/IDE docs
+      DOC_TARGETS = "man chunks";
     };
 
     buildInputs =
