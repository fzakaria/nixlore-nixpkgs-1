From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] apple-sdk: propagate the `darwin.libutil` library
Date: Tue, 05 Nov 2024 17:16:39 +0000
Message-ID: <353873.patch.877e3454bb9f@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873/commits/877e3454bb9ffa10287f068742d05159c14b4574
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SDK provides this without headers and apparently some things
try to link to it. This should help increase compatibility with the
native toolchain.
---
 pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
index f4d80eed0b49..668ac586cb01 100644
--- a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
@@ -54,6 +54,8 @@ self: super: {
       libiconv
       darwin.libresolv
       darwin.libsbuf
+      # Shipped with the SDK only as a library with no headers
+      (lib.getLib darwin.libutil)
       # Required by some SDK headers
       cupsHeaders
     ]
