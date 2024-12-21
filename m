From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perf_data_converter: update fixed derivation hash.
Date: Sat, 21 Dec 2024 21:11:29 +0000
Message-ID: <367215.patch.5439f904bd0e@nixpkgs.nixlore.dev>
In-Reply-To: <367215@nixpkgs.nixlore.dev>
References: <367215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367215/commits/5439f904bd0e9c932d9f5fdb6f31abe55a638a15
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bazel fixed derviation seems to be changing depending on some
other environmental factors that are picked up by the fixed derivation
assuming a certain context.
---
 pkgs/by-name/pe/perf_data_converter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index 9c15422977d9..718ec5e6a270 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -38,8 +38,8 @@ buildBazelPackage rec {
   fetchAttrs = {
     hash =
       {
-        aarch64-linux = "sha256-F4fYZfdCmDzJRR+z1rCLsculP9y9B8H8WHNQbFZEv+s=";
-        x86_64-linux = "sha256-rjlquK0WcB7Te2uUKKVOrL7+6PtcWQImUWTVafIsbHY=";
+        aarch64-linux = "sha256-w+HmB5AXT5fckv2zKMIupa9NWkMZtDUINH5tBs/s3jI=";
+        x86_64-linux = "sha256-PkZr5QRLbise51uodjx0cuQVDJdtgyg+pf58awgLFsU=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
