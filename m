From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: force qemuArch to "aarch64" on aarch64
Date: Fri, 11 Apr 2025 08:35:30 +0000
Message-ID: <397889.patch.904b79c69646@nixpkgs.nixlore.dev>
In-Reply-To: <397889@nixpkgs.nixlore.dev>
References: <397889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397889/commits/904b79c69646703ed42094988d827e191fe709b7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu architecture names are fixed — we're using uname here just
because it's more likely to be correct than CPU name (see e.g. POWER).
This means that aarch64 is always called aarch64, even on Darwin where
uname reports arm64.

Fixes: 61582c704327 ("lib/systems: use Darwin architecture names for `config` and `uname`")
---
 lib/systems/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 97f3d0dced17..a19972326195 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -305,6 +305,8 @@ let
           qemuArch =
             if final.isAarch32 then
               "arm"
+            else if final.isAarch64 then
+              "aarch64"
             else if final.isS390 && !final.isS390x then
               null
             else if final.isx86_64 then
