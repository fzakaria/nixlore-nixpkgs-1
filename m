From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libdovi: split outputs
Date: Sat, 15 Mar 2025 18:05:42 +0000
Message-ID: <390195.patch.9d3a65d8fed5@nixpkgs.nixlore.dev>
In-Reply-To: <390195@nixpkgs.nixlore.dev>
References: <390195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390195/commits/9d3a65d8fed527c7b6df4d6b0ebf85b69b0bd055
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
