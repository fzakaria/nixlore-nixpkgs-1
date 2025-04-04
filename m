From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.http-client-tls: jailbreak
Date: Fri, 04 Apr 2025 22:46:15 +0000
Message-ID: <396139.patch.501a92a350eb@nixpkgs.nixlore.dev>
In-Reply-To: <396139@nixpkgs.nixlore.dev>
References: <396139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396139/commits/501a92a350eb8c6e30eb362ee43e4b965c7106a4
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6ed2a1874d01..004b3f7adb39 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2714,6 +2714,9 @@ self: super: {
     })
   ] (doJailbreak super.http2-client);
 
+  # https://github.com/snoyberg/http-client/pull/563
+  http-client-tls = doJailbreak super.http-client-tls;
+
   # 2025-01-23: jailbreak to allow base >= 4.17
   warp-systemd = doJailbreak super.warp-systemd;
 
