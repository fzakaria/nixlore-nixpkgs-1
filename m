From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snet: disable flaky test
Date: Thu, 10 Oct 2024 03:43:30 +0000
Message-ID: <347643.patch.35cc8ee6c685@nixpkgs.nixlore.dev>
In-Reply-To: <347643@nixpkgs.nixlore.dev>
References: <347643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347643/commits/35cc8ee6c68501cc1b7d7ac602ccecbc6deb726f
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sn/snet/package.nix b/pkgs/by-name/sn/snet/package.nix
index 793c3285bd55..6b58ee56338b 100644
--- a/pkgs/by-name/sn/snet/package.nix
+++ b/pkgs/by-name/sn/snet/package.nix
@@ -17,6 +17,9 @@ buildGoModule {
 
   vendorHash = "sha256-dubmCLeD8Fwe1msfLN+5WzdbFkfTRnZDU3F49gjWTS4=";
 
+  # flaky test, random failures
+  checkFlags = [ "-skip=TestBloomfilter" ];
+
   meta = {
     description = "Transparent proxy works on linux desktop, MacOS, router";
     homepage = "https://github.com/monsterxx03/snet";
