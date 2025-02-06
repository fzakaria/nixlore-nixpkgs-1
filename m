From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbuffer: fix and enable strictDeps
Date: Thu, 06 Feb 2025 07:59:04 +0000
Message-ID: <379783.patch.6adcba9704a2@nixpkgs.nixlore.dev>
In-Reply-To: <379783@nixpkgs.nixlore.dev>
References: <379783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379783/commits/6adcba9704a299587128fa05a6e11e8db6b445fa
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openssl` is also a native check dependency. This doesn't affect cross,
but only native strictDeps builds.
---
 pkgs/by-name/mb/mbuffer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mb/mbuffer/package.nix b/pkgs/by-name/mb/mbuffer/package.nix
index 25b5f00be30f..d20292c5269c 100644
--- a/pkgs/by-name/mb/mbuffer/package.nix
+++ b/pkgs/by-name/mb/mbuffer/package.nix
@@ -25,8 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     which
   ];
+  nativeCheckInputs = [
+    openssl
+  ];
 
   doCheck = true;
+  strictDeps = true;
 
   meta = {
     description = "Tool for buffering data streams with a large set of unique features";
