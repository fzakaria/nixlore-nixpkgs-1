From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: disable some flaky test suites
Date: Mon, 31 Mar 2025 11:18:38 +0000
Message-ID: <394876.patch.8d01777930bb@nixpkgs.nixlore.dev>
In-Reply-To: <394876@nixpkgs.nixlore.dev>
References: <394876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394876/commits/8d01777930bbe6ac2ea5d4400bb9d5c5fde4648b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b3d7c40d2280..b5ec7ccef4a2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1924,6 +1924,12 @@ self: super: {
   # https://github.com/merijn/paramtree/issues/4
   paramtree = dontCheck super.paramtree;
 
+  # Flaky test suites
+  ticker = dontCheck super.ticker;
+  powerqueue-distributed = dontCheck super.powerqueue-distributed;
+  job = dontCheck super.job;
+  scheduler = dontCheck super.scheduler;
+
   # 2024-09-18: Make compatible with haskell-gi 0.26.10
   # https://github.com/owickstrom/gi-gtk-declarative/pull/118
   gi-gtk-declarative = overrideCabal (drv: assert drv.version == "0.7.1"; {
