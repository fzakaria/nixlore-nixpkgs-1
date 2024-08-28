From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: require big-parallel for building
Date: Wed, 28 Aug 2024 22:28:07 +0000
Message-ID: <338041.patch.9d0e41430ac6@nixpkgs.nixlore.dev>
In-Reply-To: <338041@nixpkgs.nixlore.dev>
References: <338041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338041/commits/9d0e41430ac6daa89cf07d4cc4cf0763c29d8b5d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build has timed out and been killed multiple times on hydra builds. This forces users to attempt to build it themselves, which they cannot due without sufficient resources.

(cherry picked from commit b95b048fbe2c365a13b90ad4a567a49c88cb04f7)
---
 pkgs/by-name/ka/kanidm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index 405fbfffd781..13a20f05e70b 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -100,6 +100,9 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
+  # can take over 4 hours on 2 cores and needs 16GB+ RAM
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     changelog = "https://github.com/kanidm/kanidm/releases/tag/v${version}";
     description = "A simple, secure and fast identity management platform";
