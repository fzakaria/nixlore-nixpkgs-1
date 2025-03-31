From: "NotExactlySiev" <sadrabousi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cnping: fix setcap wrapper
Date: Mon, 31 Mar 2025 12:59:57 +0000
Message-ID: <394915.patch.b6bf78eb6f0f@nixpkgs.nixlore.dev>
In-Reply-To: <394915@nixpkgs.nixlore.dev>
References: <394915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394915/commits/b6bf78eb6f0f0e6ba4816e117bf891bbe93f2f52
X-GitHub-Login: NotExactlySiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/cnping.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/cnping.nix b/nixos/modules/programs/cnping.nix
index 92e033d0b7dc..28fa89d1e56f 100644
--- a/nixos/modules/programs/cnping.nix
+++ b/nixos/modules/programs/cnping.nix
@@ -17,6 +17,8 @@ in
 
   config = lib.mkIf cfg.enable {
     security.wrappers.cnping = {
+      owner = "root";
+      group = "root";
       source = "${pkgs.cnping}/bin/cnping";
       capabilities = "cap_net_raw+ep";
     };
