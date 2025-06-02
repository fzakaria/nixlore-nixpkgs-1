From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib: expose via lib.nixos
Date: Mon, 02 Jun 2025 07:46:13 +0000
Message-ID: <413160.patch.ec1c99ea18b0@nixpkgs.nixlore.dev>
In-Reply-To: <413160@nixpkgs.nixlore.dev>
References: <413160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413160/commits/ec1c99ea18b072c1115677862dd5c49ea1b67094
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... to make it accessible downstream
---
 lib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 6f8530296044..fd387d6b5396 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -72,6 +72,9 @@ let
       options = callLibs ./options.nix;
       types = callLibs ./types.nix;
 
+      # nixos lib
+      nixos = callLibs ../nixos/lib;
+
       # constants
       licenses = callLibs ./licenses.nix;
       sourceTypes = callLibs ./source-types.nix;
