From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runiq: disable tests as a workaround for building with Rust 1.80.0
Date: Mon, 19 Aug 2024 14:13:13 +0000
Message-ID: <335826.patch.aece3b2d010d@nixpkgs.nixlore.dev>
In-Reply-To: <335826@nixpkgs.nixlore.dev>
References: <335826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335826/commits/aece3b2d010d8bf25783949285359df1429b4e64
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/runiq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/runiq/default.nix b/pkgs/tools/text/runiq/default.nix
index 022667798109..eb4e79d1e0dd 100644
--- a/pkgs/tools/text/runiq/default.nix
+++ b/pkgs/tools/text/runiq/default.nix
@@ -15,6 +15,8 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.Security
   ];
 
+  doCheck = false; # jen / bson don't build yet with Rust 1.80.0, needed for the tests
+
   meta = with lib; {
     description = "Efficient way to filter duplicate lines from input, à la uniq";
     mainProgram = "runiq";
