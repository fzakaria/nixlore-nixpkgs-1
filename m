From: "bricked" <git@bricked.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefoxpwa: add firefoxRuntime parameter
Date: Sun, 06 Jul 2025 22:24:50 +0000
Message-ID: <423036.patch.58b2008d2f59@nixpkgs.nixlore.dev>
In-Reply-To: <423036@nixpkgs.nixlore.dev>
References: <423036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423036/commits/58b2008d2f593373ea242d8ec1e26514dcd527aa
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces `firefox-unwrapped` with the overridable `firefoxRuntime`
parameter. This makes it possible to use other runtimes like
`librewolf-unwrapped`. Resolves
https://github.com/nixos/nixpkgs/issues/344442.
---
 pkgs/by-name/fi/firefoxpwa/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
index 42a9d2ea1446..b6a2b0ede03b 100644
--- a/pkgs/by-name/fi/firefoxpwa/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -1,5 +1,6 @@
 {
   extraLibs ? [ ],
+  firefoxRuntime ? firefox-unwrapped,
 
   lib,
   fetchFromGitHub,
@@ -85,9 +86,13 @@ rustPlatform.buildRustPackage rec {
   postInstall = ''
     # Runtime
     mkdir -p $out/share/firefoxpwa
-    cp -Lr ${firefox-unwrapped}/lib/firefox $out/share/firefoxpwa/runtime
+    cp -Lr ${firefoxRuntime}/lib/${firefoxRuntime.binaryName} $out/share/firefoxpwa/runtime
     chmod -R +w $out/share/firefoxpwa
 
+    if [ "${firefoxRuntime.binaryName}" != "firefox" ]; then
+      ln $out/share/firefoxpwa/runtime/${firefoxRuntime.binaryName} $out/share/firefoxpwa/runtime/firefox
+    fi
+
     # UserChrome
     cp -r userchrome $out/share/firefoxpwa
 
