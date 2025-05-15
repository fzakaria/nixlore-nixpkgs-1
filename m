From: "Daniel Schaefer" <dhs@frame.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwacom: Split binaries into bin output
Date: Thu, 15 May 2025 16:07:33 +0000
Message-ID: <407391.patch.586dcd2ac59b@nixpkgs.nixlore.dev>
In-Reply-To: <407391@nixpkgs.nixlore.dev>
References: <407391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407391/commits/586dcd2ac59b957b0ab667dd7fae9aa256e7d9b5
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #372392 I added some dependencies that blew up the closure size from
~50MB to ~200MB.

As @jtojnar suggested, we should split the bins out:

```
> nix-build -A libwacom.dev
> nix path-info -Sh ./result-dev
/nix/store/4lj0l6qlrj4nhyilj9whqffdgd17lqg3-libwacom-2.15.0-dev  193.5 MiB

> nix-build -A libwacom.lib
> nix path-info -Sh ./result-lib
/nix/store/ksz8czxv4grhbdpgimxxnflfwf0apmqc-libwacom-2.15.0-lib   56.4 MiB

> nix-build -A libwacom.bin
> nix path-info -Sh ./result-bin
/nix/store/yi794w66b6izqxk0dkzhjbbicjn3lhp3-libwacom-2.15.0-bin  193.4 MiB
```

Signed-off-by: Daniel Schaefer <dhs@frame.work>
---
 pkgs/by-name/li/libwacom/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index 5132dd488156..706d57c4c655 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+    "bin"
+    "lib"
     "dev"
   ];
 
