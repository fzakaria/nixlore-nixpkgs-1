From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libesmtp: fix gcc14 build
Date: Tue, 24 Dec 2024 21:18:29 +0000
Message-ID: <368001.patch.e92dd77c4874@nixpkgs.nixlore.dev>
In-Reply-To: <368001@nixpkgs.nixlore.dev>
References: <368001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368001/commits/e92dd77c4874cf5041e183bf491e697b103e7489
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libesmtp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libesmtp/package.nix b/pkgs/by-name/li/libesmtp/package.nix
index 27c53f54b478..453139ad2ac4 100644
--- a/pkgs/by-name/li/libesmtp/package.nix
+++ b/pkgs/by-name/li/libesmtp/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [ openssl ];
 
+  mesonFlags = lib.optional (stdenv.hostPlatform.libc == "glibc") "-Dc_args=-D_DEFAULT_SOURCE";
+
   src = fetchFromGitHub {
     owner = "libesmtp";
     repo = pname;
