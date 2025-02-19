From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixVersions.nix_2_26: Expose derivation system
Date: Wed, 19 Feb 2025 23:44:20 +0000
Message-ID: <383508.patch.7402e825371f@nixpkgs.nixlore.dev>
In-Reply-To: <383508@nixpkgs.nixlore.dev>
References: <383508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383508/commits/7402e825371fb1100fc6d18e2d1b6247bcb1fcfd
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/2_26/packaging/everything.nix    | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
index d8fc835f235d..8eb5e71f59e7 100644
--- a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
@@ -184,6 +184,12 @@ makeOutputs {
     inherit (nix-cli) version;
     # Should not be required
     inherit (drv) drvPath;
+    /**
+      The build platform's system string, used by Nix to dispatch derivations to the correct kinds of hosts.
+
+      This particular attribute is _not_ used for that purpose, but it has the same value, and some other expressions expect it to be present.
+    */
+    inherit (drv) system;
     tests = drv.tests or {};
     src = patchedSrc;
   };
