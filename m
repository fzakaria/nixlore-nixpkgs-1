From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] avro-cpp: enable tests
Date: Mon, 30 Dec 2024 10:00:53 +0000
Message-ID: <369338.patch.def661a1ae18@nixpkgs.nixlore.dev>
In-Reply-To: <369338@nixpkgs.nixlore.dev>
References: <369338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369338/commits/def661a1ae187db45baaf52162e3aa01624dedd9
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unit tests are built unconditionally by the build system.
Might as well run them, since they take very little time to execute.
---
 pkgs/by-name/av/avro-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/av/avro-cpp/package.nix b/pkgs/by-name/av/avro-cpp/package.nix
index a21d247bb272..753b374e9039 100644
--- a/pkgs/by-name/av/avro-cpp/package.nix
+++ b/pkgs/by-name/av/avro-cpp/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     fmt
   ];
 
+  doCheck = true;
+
   meta = {
     description = "C++ library which implements parts of the Avro Specification";
     mainProgram = "avrogencpp";
