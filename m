From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin.linux-builder: Disable installer tools
Date: Sun, 19 Nov 2023 20:35:00 +0000
Message-ID: <268574.patch.f3e9d7f84bfc@nixpkgs.nixlore.dev>
In-Reply-To: <268574@nixpkgs.nixlore.dev>
References: <268574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268574/commits/f3e9d7f84bfc569b5bf85c43d1b25d8770b0d7b4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/macos-builder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 5454b29f2eb9..6c2602881d6b 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -112,6 +112,9 @@ in
     environment.extraSetup = ''
       rm --force $out/bin/{nix-instantiate,nix-build,nix-shell,nix-prefetch*,nix}
     '';
+    # Deployment is by image.
+    # TODO system.switch.enable = false;?
+    system.disableInstallerTools = true;
 
     nix.settings = {
       auto-optimise-store = true;
