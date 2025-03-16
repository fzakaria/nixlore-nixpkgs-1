From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixVersions.nix_2_26: Expose derivation system
Date: Sun, 16 Mar 2025 20:12:37 +0000
Message-ID: <390479.patch.0b47a5f6aa8b@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/0b47a5f6aa8bb61010c205b4277fe1580d802c92
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7402e825371fb1100fc6d18e2d1b6247bcb1fcfd)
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
