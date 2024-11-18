From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] linuxManualConfig: don't leak rust-lib-src paths into the final binary
Date: Mon, 18 Nov 2024 12:32:24 +0000
Message-ID: <356944.patch.e1ec45316b95@nixpkgs.nixlore.dev>
In-Reply-To: <356944@nixpkgs.nixlore.dev>
References: <356944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356944/commits/e1ec45316b956607d3ec05a4130adc4a5ba6303c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9dd1da7475146cdc8937038b9341e8e19bcf5278)
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index dde97da30c5f..a3a35a6b4585 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -150,6 +150,10 @@ let
 
       RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
 
+      # avoid leaking Rust source file names into the final binary, which adds
+      # a false dependency on rust-lib-src on targets with uncompressed kernels
+      KRUSTFLAGS = lib.optionalString withRust "--remap-path-prefix ${rustPlatform.rustLibSrc}=/";
+
       patches =
         map (p: p.patch) kernelPatches
         # Required for deterministic builds along with some postPatch magic.
