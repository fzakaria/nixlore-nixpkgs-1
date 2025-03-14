From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libdovi: split outputs
Date: Fri, 14 Mar 2025 21:44:49 +0000
Message-ID: <389952.patch.9d3a65d8fed5@nixpkgs.nixlore.dev>
In-Reply-To: <389952@nixpkgs.nixlore.dev>
References: <389952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389952/commits/9d3a65d8fed527c7b6df4d6b0ebf85b69b0bd055
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdovi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libdovi/package.nix b/pkgs/by-name/li/libdovi/package.nix
index 97935191ef1d..ed215c94e70c 100644
--- a/pkgs/by-name/li/libdovi/package.nix
+++ b/pkgs/by-name/li/libdovi/package.nix
@@ -11,6 +11,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libdovi";
   version = "3.3.1";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchCrate {
     pname = "dolby_vision";
     inherit (finalAttrs) version;
