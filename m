From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/macos-builder.nix: Explain how to keep it stateless
Date: Tue, 09 Jul 2024 00:02:58 +0000
Message-ID: <325674.patch.7169b327d0ad@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674/commits/7169b327d0ad5bf2568a9c5ee7a7eca72fee3570
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/macos-builder.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 786e26cf98f7..2395cf19331e 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -203,6 +203,23 @@ in
         has a dependency on stateVersion.
 
           nix-instantiate --attr darwin.linux-builder --show-trace
+
+        To solve the problem, if you encounter this error as a NixOS maintainer:
+
+        1. Make sure the stateVersion-dependent behavior can also be controlled
+           directly with one (or perhaps a few) options.
+        2. Add a definition to nixos/modules/profiles/macos-builder.nix with
+           a higher priority than the option default.
+            - `mkDefault` if it's ok for users to override the _option default_.
+            - a normal definition if users should think twice to override it.
+
+        To solve the problem as a user:
+
+        Assuming a change didn't slip through Nixpkgs CI, you've probably enabled
+        an extra module in your configuration that depends on stateVersion. You
+        can either disable the module or set the stateVersion to the latest or
+        upcoming release. If you do so, your configuration may lag behind the
+        latest Nixpkgs changes and best practices.
       '');
     };
 
