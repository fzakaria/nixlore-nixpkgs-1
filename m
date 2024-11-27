From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hdf4: use Ninja
Date: Wed, 27 Nov 2024 05:24:29 +0000
Message-ID: <359497.patch.b2fc6f1ac86b@nixpkgs.nixlore.dev>
In-Reply-To: <359497@nixpkgs.nixlore.dev>
References: <359497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359497/commits/b2fc6f1ac86b9be6a1b506ae5f6a9ef3f9b93c5f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hd/hdf4/package.nix b/pkgs/by-name/hd/hdf4/package.nix
index a61bcc3a0ea7..8a058c922244 100644
--- a/pkgs/by-name/hd/hdf4/package.nix
+++ b/pkgs/by-name/hd/hdf4/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   fixDarwinDylibNames,
   cmake,
+  ninja,
   libjpeg,
   uselibtirpc ? stdenv.hostPlatform.isLinux,
   libtirpc,
@@ -30,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       cmake
+      ninja
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       fixDarwinDylibNames
