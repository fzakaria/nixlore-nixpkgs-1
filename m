From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 3proxy: fixup build with gcc14
Date: Mon, 23 Dec 2024 17:54:06 +0000
Message-ID: <367714.patch.75e16a460707@nixpkgs.nixlore.dev>
In-Reply-To: <367714@nixpkgs.nixlore.dev>
References: <367714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367714/commits/75e16a4607079ee2ec38b8cf3a38b34917977860
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3proxy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index 819c6a13a3c2..ad9c639ea45a 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
     rm -fr $out/var
   '';
 
+  # common.c:208:9: error: initialization of 'int (*)(struct pollfd *, unsigned int,  int)' from incompatible pointer type 'int (*)(struct pollfd *, nfds_t,  int)' {aka 'int (*)(struct pollfd *, long unsigned int,  int)'}
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   passthru.tests = {
     smoke-test = nixosTests._3proxy;
   };
