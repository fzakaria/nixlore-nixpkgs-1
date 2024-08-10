From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: add pinned devshell
Date: Sat, 10 Aug 2024 02:27:11 +0000
Message-ID: <333582.patch.112cef0f1d2e@nixpkgs.nixlore.dev>
In-Reply-To: <333582@nixpkgs.nixlore.dev>
References: <333582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333582/commits/112cef0f1d2ee9f3820ad09228944d7ea323e157
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/flake.nix b/flake.nix
index b22cf56a9b5f..bb7d0d5d4de3 100644
--- a/flake.nix
+++ b/flake.nix
@@ -77,6 +77,10 @@
         }).nixos.manual;
       };
 
+      devShells = forAllSystems (system: {
+        default = import ./shell.nix { inherit system; };
+      });
+
       # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
       # through this attribute are "legacy" packages. Instead, `legacyPackages`
       # is used here as a substitute attribute name for `packages`. The problem
