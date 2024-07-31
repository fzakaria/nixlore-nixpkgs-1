From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: propagate nss.tools from nss.dev
Date: Wed, 31 Jul 2024 08:48:56 +0000
Message-ID: <331229.patch.b7655cd81467@nixpkgs.nixlore.dev>
In-Reply-To: <331229@nixpkgs.nixlore.dev>
References: <331229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331229/commits/b7655cd814674352bffe76953084b637e98b3b41
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* people expect to get the tools when:
 - adding `nss` to build inputs
 - doing `nix-shell -p nss`

And `command-not-found` is unhelpful there either: #129713

(.out still won't depend on .tools, of course)
---
 pkgs/development/libraries/nss/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index 7ef488cca4c1..3f4c9361a90f 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
   '';
 
   outputs = [ "out" "dev" "tools" ];
+  propagatedBuildOutputs = [ "out" "tools" ]; # provide also .tools by default
 
   buildPhase =
     let
