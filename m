From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] miniupnpc: fix on darwin
Date: Thu, 06 Mar 2025 09:41:51 +0000
Message-ID: <387547.patch.5232aceb7b50@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547/commits/5232aceb7b5025eac71b7ef2c6360c8af4c346d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/miniupnpc/package.nix b/pkgs/by-name/mi/miniupnpc/package.nix
index b8b2fc0234e3..2b240ff1c5e5 100644
--- a/pkgs/by-name/mi/miniupnpc/package.nix
+++ b/pkgs/by-name/mi/miniupnpc/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
     mv $out/bin/external-ip.sh $out/bin/external-ip
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.tests = {
     inherit (nixosTests) upnp;
   };
