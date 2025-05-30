From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/74] ulog-cpp: fix hardcoded upstream CMake project version
Date: Fri, 30 May 2025 06:59:48 +0000
Message-ID: <412266.patch.f308dee2d090@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/f308dee2d09015288c68df22934dc67ef9872f7e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMakeLists.txt's own project(ulog_cpp VERSION 1.0.0 ...) has been
hardcoded at 1.0.0 since the v1.0.1 tag and never bumped alongside
real releases/commits, so a consumer's find_package(ulog_cpp 1.0.1)
rejects this (chronologically newer) checkout as "too old". Patch the
version in via postPatch so the installed Config reports the real
version.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/ul/ulog-cpp/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ul/ulog-cpp/package.nix b/pkgs/by-name/ul/ulog-cpp/package.nix
index 7eaa8a47230f..f9272da05570 100644
--- a/pkgs/by-name/ul/ulog-cpp/package.nix
+++ b/pkgs/by-name/ul/ulog-cpp/package.nix
@@ -22,6 +22,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-D2fsr/SmATk6AFGLP0uWpVm5lxMJglKwCjErpM2/TaU=";
   };
 
+  # CMakeLists.txt's own project(ulog_cpp VERSION 1.0.0 ...) has been
+  # hardcoded at 1.0.0 since the v1.0.1 tag (and since, well past this pinned
+  # commit) - never bumped alongside real releases/commits - so any
+  # consumer's find_package(ulog_cpp 1.0.1) rejects this (chronologically
+  # newer) checkout as "too old". Keep the installed Config's version
+  # honest.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "VERSION 1.0.0" "VERSION ${builtins.elemAt (lib.splitString "-" finalAttrs.version) 0}"
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ doctest ];
 
