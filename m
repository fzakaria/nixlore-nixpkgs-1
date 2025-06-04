From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snx-rs: 3.1.2 -> 4.4.1
Date: Wed, 04 Jun 2025 13:26:45 +0000
Message-ID: <413854.r2896738418@nixpkgs.nixlore.dev>
In-Reply-To: <413854@nixpkgs.nixlore.dev>
References: <413854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413854#pullrequestreview-2896738418
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the new hashes, I suggest trying `passthru.updateScript` first. This script was added in b40e6078bfe734581f85e8980debc16dd06be83a.
However, the build after updater seems to be failing now (log: https://nixpkgs-update-logs.nix-community.org/snx-rs/2025-06-03.log).
Could you try to fix the build steps after updating the hashes?


```console
> nix-shell --pure ./maintainers/scripts/update.nix --argstr package snx-rs
this derivation will be built:
  /nix/store/jnw8q2xdvj0vq7zcmqlmgr5h4lrqajha-packages.json.drv
building '/nix/store/jnw8q2xdvj0vq7zcmqlmgr5h4lrqajha-packages.json.drv'...

Going to be running update for following packages:
 - snx-rs-3.1.2

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - snx-rs-3.1.2: UPDATING ...
 - snx-rs-3.1.2: DONE.

Packages updated!

> git diff
diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
index be931652bd21..6e36051611c6 100644
--- a/pkgs/by-name/sn/snx-rs/package.nix
+++ b/pkgs/by-name/sn/snx-rs/package.nix
@@ -18,13 +18,13 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "snx-rs";
-  version = "3.1.2";
+  version = "4.4.1";

   src = fetchFromGitHub {
     owner = "ancwrd1";
     repo = "snx-rs";
     tag = "v${version}";
-    hash = "sha256-bLuIXd2pqqiyEP+lDTJYVDZkRZ0HcDkKFZd/qlpuf98=";
+    hash = "sha256-Juv38ALXf1nMeokBH7Z+39oIscXW7S+OxdD/ZSNs49U=";
   };

   passthru.updateScript = nix-update-script { };
@@ -57,7 +57,7 @@ rustPlatform.buildRustPackage rec {
   ];

   useFetchCargoVendor = true;
-  cargoHash = "sha256-E5OJVf9CkLn5mFtk4Yacs2OIvAuIw0idSs7QuTNvfgU=";
+  cargoHash = "sha256-NcoTdu/CQRu0RuZjlngP8lTPaomEiPTcfn2hAt+YjwA=";

   meta = {
     description = "Open source Linux client for Checkpoint VPN tunnels";
```
