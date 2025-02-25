From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-settings-daemon: Add GEOCLUE_AGENT to build environment
Date: Tue, 25 Feb 2025 06:12:23 +0000
Message-ID: <384950.patch.3604f213fbd6@nixpkgs.nixlore.dev>
In-Reply-To: <384950@nixpkgs.nixlore.dev>
References: <384950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384950/commits/3604f213fbd61f1c6285b3a22d5e28709e6acf1e
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add GEOCLUE_AGENT to the build environment, since it has a recommended
dependency on GEOCLUE_AGENT in the control file.

I originally tried setting the `geoclue_agent` through the makefile
options, since that seemed more correct. I am not quite sure why that
didn't work - even with a patched upstream makefile?

Eg.

```
makeFlags = [
    "prefix=$(out)"
    "geoclue_agent=${lib.getLib geoclue2-with-demo-agent}/libexec/geoclue-2.0/demos/agent"
    "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
    ];
```

I expected this to work.
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 36a9c77de543..19a65681bf07 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   rustPlatform,
   pkg-config,
+  geoclue2-with-demo-agent,
   libinput,
   udev,
 }:
@@ -28,6 +29,8 @@ rustPlatform.buildRustPackage rec {
     udev
   ];
 
+  env.GEOCLUE_AGENT = "${lib.getLib geoclue2-with-demo-agent}/libexec/geoclue-2.0/demos/agent";
+
   makeFlags = [
     "prefix=$(out)"
     "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
