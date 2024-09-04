From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] botan: do not install python module
Date: Wed, 04 Sep 2024 14:49:10 +0000
Message-ID: <339560.patch.d386719eb17c@nixpkgs.nixlore.dev>
In-Reply-To: <339560@nixpkgs.nixlore.dev>
References: <339560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339560/commits/d386719eb17c6e9150b8b5d0e60be49f8136589b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has never been patched and thus doesn't work on NixOS. If we
eventually want to use this we should create a separate package.
---
 pkgs/development/libraries/botan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index ba4883858303..907d9de86764 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -53,6 +53,7 @@ let
       botanConfigureFlags =
         [
           "--prefix=${placeholder "out"}"
+          "--no-install-python-module"
           "--with-bzip2"
           "--with-zlib"
         ]
