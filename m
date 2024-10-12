From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_curl:_don=E2=80=99t_skip_`passthru.tests.static`_on?= =?utf-8?q?_`x86=5F64-darwin`?=
Date: Sat, 12 Oct 2024 01:50:24 +0000
Message-ID: <348023.patch.12f8f3a49e94@nixpkgs.nixlore.dev>
In-Reply-To: <348023@nixpkgs.nixlore.dev>
References: <348023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348023/commits/12f8f3a49e94a74a08d4ef6d7d97a07025531cb7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works since <https://github.com/NixOS/nixpkgs/pull/346950>.
---
 pkgs/tools/networking/curl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 7f17b9b48752..99d5ac51de6d 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -219,7 +219,6 @@ stdenv.mkDerivation (finalAttrs: {
       # nginx-http3 = useThisCurl nixosTests.nginx-http3;
       nginx-http3 = nixosTests.nginx-http3;
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    } // lib.optionalAttrs (stdenv.hostPlatform.system != "x86_64-darwin") {
       static = pkgsStatic.curl;
     } // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
       fetchpatch = tests.fetchpatch.simple.override { fetchpatch = (fetchpatch.override { fetchurl = useThisCurl fetchurl; }) // { version = 1; }; };
