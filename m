From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: 5.0.1 -> 5.2.0
Date: Mon, 23 Jun 2025 17:06:14 +0000
Message-ID: <419325.patch.69f45eaad3a6@nixpkgs.nixlore.dev>
In-Reply-To: <419325@nixpkgs.nixlore.dev>
References: <419325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419325/commits/69f45eaad3a67b30395d03cf0d37ede20d8ae4c7
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index bfd11d3ae64e..b8696cd294cb 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -88,6 +88,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-U6Rs1G73EYSFxKv0q0B8GBY5u4Y0JD7A7R98HoKZvsY=";
   };
 
+  postPatch = ''
+    patchShebangs tools/generate_styles_string.sh
+  '';
+
   nativeBuildInputs = [
     cmake
     desktop-file-utils
