From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seabios: make reproducible
Date: Mon, 24 Feb 2025 15:23:51 +0000
Message-ID: <384792.patch.3e1df6465b86@nixpkgs.nixlore.dev>
In-Reply-To: <384792@nixpkgs.nixlore.dev>
References: <384792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384792/commits/3e1df6465b86b563fe70f3ff82705d895ef0e40b
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If .version doesn't exist, seabios uses the current time as the version
number instead.
---
 pkgs/by-name/se/seabios/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
index 32ca4b294d03..99d900676185 100644
--- a/pkgs/by-name/se/seabios/package.nix
+++ b/pkgs/by-name/se/seabios/package.nix
@@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hWemj83cxdY8p+Jhkh5GcPvI0Sy5aKYZJCsKDjHTUUk=";
   };
 
+  postPatch = ''
+    echo ${finalAttrs.version} > .version
+  '';
+
   outputs = [
     "out"
     "doc"
