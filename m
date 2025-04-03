From: "3pleX-dev" <afuadajoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyan: ensure reproducible builds by disabling ad-hoc codesigning
Date: Thu, 03 Apr 2025 22:20:32 +0000
Message-ID: <395875.patch.2267acba7097@nixpkgs.nixlore.dev>
In-Reply-To: <395875@nixpkgs.nixlore.dev>
References: <395875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395875/commits/2267acba70973a06b9a4e9014493ee884bca284f
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ny/nyan/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ny/nyan/package.nix b/pkgs/by-name/ny/nyan/package.nix
index be3b8891c96a..f60e05c5075b 100644
--- a/pkgs/by-name/ny/nyan/package.nix
+++ b/pkgs/by-name/ny/nyan/package.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     flex
   ];
 
+  preConfigure = lib.optional stdenv.hostPlatform.isDarwin ''
+    # fixes non-determinism between builds on macos
+    export LDFLAGS="$LDFLAGS -Wl,-no_adhoc_codesign"
+  '';
+
   nativeInstallCheckHooks = [
     versionCheckHook
   ];
