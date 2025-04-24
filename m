From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_100/100]_apple-sdk:_fix_stub_processing_clean=E2=80=90up?=
Date: Thu, 24 Apr 2025 19:02:31 +0000
Message-ID: <401526.patch.cb1de51390a7@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/cb1de51390a73668586d53cd515f3efbe5613804
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-delete-input` doesn’t work here, for whatever reason.
---
 pkgs/by-name/ap/apple-sdk/common/process-stubs.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
index d562816c17bd..1720d9f27cd7 100644
--- a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
@@ -35,7 +35,8 @@ self: super: {
           | .main_library.reexported_libraries[].names[] |= select([.] | inside($libs) | not)
         ' > usr/lib/$libSystem~
         # Convert libSystem back to tbd-v4 because not all tooling supports the JSON-based format yet.
-        llvm-readtapi -delete-input --filetype=tbd-v4 usr/lib/$libSystem~ -o usr/lib/$libSystem
+        llvm-readtapi --filetype=tbd-v4 usr/lib/$libSystem~ -o usr/lib/$libSystem
+        rm usr/lib/$libSystem~
       done
     '';
 }
