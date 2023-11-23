From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ankisyncd: disable non-existant checks
Date: Thu, 23 Nov 2023 08:35:33 +0000
Message-ID: <269398.patch.7e3490316ea9@nixpkgs.nixlore.dev>
In-Reply-To: <269398@nixpkgs.nixlore.dev>
References: <269398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269398/commits/7e3490316ea92daf5626354d5db7da4a79b81053
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no rust level tests, so disable automatic tests:
ankisyncd> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
---
 pkgs/servers/ankisyncd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
index 5958f32b5dcc..42f15491fcd7 100644
--- a/pkgs/servers/ankisyncd/default.nix
+++ b/pkgs/servers/ankisyncd/default.nix
@@ -60,6 +60,9 @@ in rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ protobuf ];
 
+  # no rust-level test, skip useless build
+  doCheck = false;
+
   meta = with lib; {
     description = "Standalone unofficial anki sync server";
     homepage = "https://github.com/ankicommunity/anki-sync-server-rs";
