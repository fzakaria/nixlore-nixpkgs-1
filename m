From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cmake: don't fail here
Date: Tue, 20 Feb 2024 10:08:16 +0000
Message-ID: <290170.patch.0cb5f0ecc643@nixpkgs.nixlore.dev>
In-Reply-To: <290170@nixpkgs.nixlore.dev>
References: <290170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290170/commits/0cb5f0ecc643c0bd20df1abe46b74687f4666f95
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 42dbacac67b9..4cb6d9e32a89 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YJqbmFcqal6kd/kSz/uXMQntTQpqaz+eI1PSzcBIcI4=";
   };
 
+  dontFailFixCmake = true;
+
   patches = [
     # Don't search in non-Nix locations such as /usr, but do search in our libc.
     ./001-search-path.diff
