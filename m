From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mullvad: fix tests in darwin sandbox
Date: Thu, 30 Jan 2025 09:49:53 +0000
Message-ID: <377934.patch.1ebaeb4efa5b@nixpkgs.nixlore.dev>
In-Reply-To: <377934@nixpkgs.nixlore.dev>
References: <377934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377934/commits/1ebaeb4efa5b257fccbfe20870322188db8d69db
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad/mullvad.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
index 3b29d73675f8..6935218bcb04 100644
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ b/pkgs/applications/networking/mullvad/mullvad.nix
@@ -101,6 +101,7 @@ rustPlatform.buildRustPackage rec {
         --set-default MULLVAD_RESOURCE_DIR "$out/share/mullvad"
     '';
 
+  __darwinAllowLocalNetworking = true;
   passthru = {
     inherit libwg;
     inherit openvpn-mullvad;
