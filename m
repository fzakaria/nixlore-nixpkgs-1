From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustls-ffi: remove superseded non-by-name version
Date: Thu, 03 Oct 2024 23:03:03 +0000
Message-ID: <346271.patch.7c2ece28c87c@nixpkgs.nixlore.dev>
In-Reply-To: <346271@nixpkgs.nixlore.dev>
References: <346271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346271/commits/7c2ece28c87c3f1c8ca2c8536a6ea53d49eb2f43
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rustls-ffi/default.nix          | 52 -------------------
 1 file changed, 52 deletions(-)
 delete mode 100644 pkgs/development/libraries/rustls-ffi/default.nix

diff --git a/pkgs/development/libraries/rustls-ffi/default.nix b/pkgs/development/libraries/rustls-ffi/default.nix
deleted file mode 100644
index 92dffbc2682f..000000000000
--- a/pkgs/development/libraries/rustls-ffi/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  Security,
-  apacheHttpd,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rustls-ffi";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "rustls";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-IDIWN5g1aaE6SDdXSm4WYK6n+BpuypPYQITuDj1WJEc=";
-  };
-
-  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
-
-  cargoLock.lockFile = ./Cargo.lock;
-  postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    make install DESTDIR=${placeholder "out"}
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    apacheHttpd = apacheHttpd.override { modTlsSupport = true; };
-    # Currently broken notably because of https://github.com/curl/curl/issues/13248
-    # curl = curl.override { opensslSupport = false; rustlsSupport = true; };
-  };
-
-  meta = with lib; {
-    description = "C-to-rustls bindings";
-    homepage = "https://github.com/rustls/rustls-ffi/";
-    license = with lib.licenses; [
-      mit
-      asl20
-      isc
-    ];
-    maintainers = [ maintainers.lesuisse ];
-  };
-}
