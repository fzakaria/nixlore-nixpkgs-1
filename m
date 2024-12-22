From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] asak: cleanup
Date: Sun, 22 Dec 2024 13:25:10 +0000
Message-ID: <367372.patch.224730a6a622@nixpkgs.nixlore.dev>
In-Reply-To: <367372@nixpkgs.nixlore.dev>
References: <367372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367372/commits/224730a6a62207b1575d04af2653e73d6187477a
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asak/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/as/asak/package.nix b/pkgs/by-name/as/asak/package.nix
index 186980d2db4c..1bcb077d90ca 100644
--- a/pkgs/by-name/as/asak/package.nix
+++ b/pkgs/by-name/as/asak/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "chaosprint";
     repo = "asak";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Kq1WdVcTRdz6vJxUDd0bqb2bfrNGCl611upwYploR7w=";
   };
 
@@ -27,11 +27,8 @@ rustPlatform.buildRustPackage rec {
     libjack2
   ];
 
-  # There is no tests
-  doCheck = false;
-
   meta = {
-    description = "A cross-platform audio recording/playback CLI tool with TUI, written in Rust";
+    description = "Cross-platform audio recording/playback CLI tool with TUI, written in Rust";
     homepage = "https://github.com/chaosprint/asak";
     changelog = "https://github.com/chaosprint/asak/releases/tag/v${version}";
     license = lib.licenses.mit;
