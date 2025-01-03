From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resources: show Nvidia GPU info
Date: Fri, 03 Jan 2025 05:40:54 +0000
Message-ID: <370503.patch.0fbd8db60d99@nixpkgs.nixlore.dev>
In-Reply-To: <370503@nixpkgs.nixlore.dev>
References: <370503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370503/commits/0fbd8db60d99b7a2ed1c120f816762990064a166
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, resources failed to show Nvidia GPU info because it failed
to load libnvidia-ml.so.

```console
$ RUST_LOG=resources=debug resources
...
WARN  resources::utils::gpu::nvidia > Connection to NVML failed, reason: a libloading error occurred: libnvidia-ml.so: cannot open shared object file: No such file or directory
...
```

(cherry picked from commit ae0678af25049f75e8f956d601c6b7049651b6ee)
---
 pkgs/by-name/re/resources/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index 080abee14620..334d25e93810 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , appstream-glib
+, autoAddDriverRunpath
 , cargo
 , desktop-file-utils
 , meson
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     appstream-glib
+    autoAddDriverRunpath
     desktop-file-utils
     meson
     ninja
