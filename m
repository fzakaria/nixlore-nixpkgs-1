From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesos-dns: use finalAttrs
Date: Thu, 29 May 2025 03:05:43 +0000
Message-ID: <411953.patch.4a0f12312a19@nixpkgs.nixlore.dev>
In-Reply-To: <411953@nixpkgs.nixlore.dev>
References: <411953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411953/commits/4a0f12312a19e23fd3ee10a35a945819ddc146c8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesos-dns/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/mesos-dns/package.nix b/pkgs/by-name/me/mesos-dns/package.nix
index 1ae38d4ac4cb..d70fa1793cce 100644
--- a/pkgs/by-name/me/mesos-dns/package.nix
+++ b/pkgs/by-name/me/mesos-dns/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mesos-dns";
   version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "m3scluster";
     repo = "mesos-dns";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/zcjQ2AxZ17rAxrRmfztj5gH1pu2QswJgaCE022FieU=";
   };
 
@@ -26,10 +26,10 @@ buildGoModule rec {
 
   meta = {
     homepage = "https://m3scluster.github.io/mesos-dns/";
-    changelog = "https://github.com/m3scluster/mesos-dns/releases/tag/v${version}";
+    changelog = "https://github.com/m3scluster/mesos-dns/releases/tag/v${finalAttrs.version}";
     description = "DNS-based service discovery for Mesos";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "mesos-dns";
   };
-}
+})
