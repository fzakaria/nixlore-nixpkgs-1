From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] systemd: remote journal requires gnutls to accept `--trust`
Date: Thu, 21 Mar 2024 23:10:37 +0000
Message-ID: <297870.patch.3b1e5bffa778@nixpkgs.nixlore.dev>
In-Reply-To: <297870@nixpkgs.nixlore.dev>
References: <297870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297870/commits/3b1e5bffa778c9e855eea04841d6bee041629686
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-journal-gatewayd test fails because of this.
See
https://github.com/systemd/systemd/blob/ec0bc263d7d250d4029e8ffe7e3a888c12453331/src/journal-remote/journal-gatewayd.c#L1046-L1062

An alternative would be to either introduce a new option to selectively
enable gnutls for those who need it (and for our VM test), but that's
also not great in terms of discoverability.
---
 nixos/tests/systemd-journal-gateway.nix    | 3 ++-
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-journal-gateway.nix b/nixos/tests/systemd-journal-gateway.nix
index 1d20943f2388..83b79f5cd264 100644
--- a/nixos/tests/systemd-journal-gateway.nix
+++ b/nixos/tests/systemd-journal-gateway.nix
@@ -43,7 +43,8 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
 
     def copy_pem(file: str):
       machine.copy_from_host(source=f"{tmpdir}/{file}", target=f"/run/secrets/{file}")
-      machine.succeed(f"chmod 644 /run/secrets/{file}")
+      machine.succeed(f"chmod 600 /run/secrets/{file}")
+      machine.succeed(f"chown systemd-journal-gateway /run/secrets/{file}")
 
     with subtest("Copying keys and certificates"):
       machine.succeed("mkdir -p /run/secrets/{client,server}")
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index d07150493fc3..e67ac7d48062 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -605,7 +605,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "qrencode" withQrencode)
     (lib.mesonEnable "vmspawn" withVmspawn)
     (lib.mesonEnable "xenctrl" false)
-    (lib.mesonEnable "gnutls" false)
+    (lib.mesonEnable "gnutls" withRemote)
     (lib.mesonEnable "xkbcommon" false)
     (lib.mesonEnable "man" true)
 
