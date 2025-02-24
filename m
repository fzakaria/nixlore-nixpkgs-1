From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mumble: Add dependency on nix provided microsoft-gsl library
Date: Mon, 24 Feb 2025 06:42:23 +0000
Message-ID: <384691.patch.97d7f7cd630d@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691/commits/97d7f7cd630da537b111860976f9243fbe5cf179
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 4e56965ff8f7..d666d85d8387 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -32,6 +32,7 @@
   libpulseaudio,
   speechdSupport ? false,
   speechd-minimal,
+  microsoft-gsl,
 }:
 
 let
@@ -57,12 +58,14 @@ let
           boost
           poco
           protobuf
+          microsoft-gsl
         ] ++ (overrides.buildInputs or [ ]);
 
         cmakeFlags = [
           "-D g15=OFF"
           "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
           "-D BUILD_NUMBER=${lib.versions.patch source.version}"
+          "-D bundled-gsl=OFF"
         ] ++ (overrides.cmakeFlags or [ ]);
 
         preConfigure = ''
