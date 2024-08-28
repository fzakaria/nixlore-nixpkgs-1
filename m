From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: require big-parallel for building
Date: Wed, 28 Aug 2024 19:09:27 +0000
Message-ID: <338001.patch.b95b048fbe2c@nixpkgs.nixlore.dev>
In-Reply-To: <338001@nixpkgs.nixlore.dev>
References: <338001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338001/commits/b95b048fbe2c365a13b90ad4a567a49c88cb04f7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build has timed out and been killed multiple times on hydra builds. This forces users to attempt to build it themselves, which they cannot due without sufficient resources.
---
 pkgs/by-name/ka/kanidm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index 840b21b04d35..4a6272992787 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -122,6 +122,9 @@ rustPlatform.buildRustPackage rec {
     withSecretProvisioning = kanidm.override { enableSecretProvisioning = true; };
   };
 
+  # can take over 4 hours on 2 cores and needs 16GB+ RAM
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     changelog = "https://github.com/kanidm/kanidm/releases/tag/v${version}";
     description = "Simple, secure and fast identity management platform";
