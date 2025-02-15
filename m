From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/5]_darwin.libffi:_install_Apple=E2=80=99s_`ffi.h`_head?= =?utf-8?q?er?=
Date: Sat, 15 Feb 2025 19:59:02 +0000
Message-ID: <382404.patch.9f527b1e27c6@nixpkgs.nixlore.dev>
In-Reply-To: <382404@nixpkgs.nixlore.dev>
References: <382404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382404/commits/9f527b1e27c6b934e5fd88aaf4063220b674f3e4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This header contains availability annotations for libffi functions,
which some packages (such as Python’s) check to determine whether they
are building against Apple’s libffi fork.
---
 .../darwin/apple-source-releases/libffi/package.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix
index c50bbfd8c5a0..4b9250ff97cd 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix
@@ -66,6 +66,9 @@ mkAppleDerivation (finalAttrs: {
     # The Darwin SDK puts the headers in `include/ffi`. Add a symlink for compatibility.
     ''
       ln -s "$dev/include" "$dev/include/ffi"
+      # Make sure Apple’s header with availability annotations is installed in place of the generated one.
+      # Use `macCatalyst` instead of `iosmac` to avoid errors due to invalid availability annotations.
+      substitute darwin/include/ffi.h "$dev/include/ffi.h" --replace-fail iosmac macCatalyst
     ''
     # Install the trampoline dylib since it is build manually.
     + lib.optionalString stdenv.hostPlatform.isAarch64 ''
