From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] adaptivecpp: mark tests as broken on darwin
Date: Sun, 01 Dec 2024 22:22:53 +0000
Message-ID: <360893.patch.875e3cf567cb@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/875e3cf567cbfc289f74d16bb226fe8e4ad00bbc
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adaptivecpp/tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/adaptivecpp/tests.nix b/pkgs/development/compilers/adaptivecpp/tests.nix
index 25e656cb2fb2..572f56696aec 100644
--- a/pkgs/development/compilers/adaptivecpp/tests.nix
+++ b/pkgs/development/compilers/adaptivecpp/tests.nix
@@ -39,4 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = "touch $out";
+
+  # currently fails to build
+  # see https://logs.ofborg.org/?key=nixos/nixpkgs.360893&attempt_id=3b1feb45-0b7d-4cf1-8e38-917afcc12c67
+  meta.broken = stdenv.isDarwin;
 })
