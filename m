From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] systemd: expose withTpm2Units
Date: Thu, 16 Jan 2025 03:54:02 +0000
Message-ID: <374214.patch.561f1f7a6ea5@nixpkgs.nixlore.dev>
In-Reply-To: <374214@nixpkgs.nixlore.dev>
References: <374214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374214/commits/561f1f7a6ea59a905598c8d1706787690825ec70
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exposes if a special trio of options are enabled in the systemd build,
for convenience when accessing in NixOS modules.
---
 pkgs/os-specific/linux/systemd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index db21f9fb7d54..8abead4eeddc 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -892,6 +892,10 @@ stdenv.mkDerivation (finalAttrs: {
       kbd
       ;
 
+    # Many TPM2-related units are only installed if this trio of features are
+    # enabled. See https://github.com/systemd/systemd/blob/876ee10e0eb4bbb0920bdab7817a9f06cc34910f/units/meson.build#L521
+    withTpm2Units = withTpm2Tss && withBootloader && withOpenSSL;
+
     tests =
       let
         # Some entries in the `nixosTests.systemd-*` set of attributes are collections of tests,
