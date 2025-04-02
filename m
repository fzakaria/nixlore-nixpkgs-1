From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: fix pkgsExtraHardening bootstrapping
Date: Wed, 02 Apr 2025 20:42:50 +0000
Message-ID: <395592.patch.5eb46d6869d9@nixpkgs.nixlore.dev>
In-Reply-To: <395592@nixpkgs.nixlore.dev>
References: <395592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395592/commits/5eb46d6869d952d8593037ac2929805eec256b2e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgot to mark pacret as unsupported on the darwin bootstrap
compiler
---
 pkgs/stdenv/darwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index a13eb2cd7816..759b64d0af34 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -479,6 +479,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                       isFromBootstrapFiles = true;
                       hardeningUnsupportedFlags = [
                         "fortify3"
+                        "pacret"
                         "shadowstack"
                         "stackclashprotection"
                         "zerocallusedregs"
