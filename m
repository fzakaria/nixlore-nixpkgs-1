From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/nixpkgs: deprecate `==` support for `hostPlatform` & `buildPlatform`
Date: Fri, 07 Feb 2025 06:04:28 +0000
Message-ID: <380005.patch.c0509c5baef0@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005/commits/c0509c5baef0e29e4676c510b6f9ccd0abedc413
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 0fa3f936f006..5edc9f164606 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -226,7 +226,15 @@ in
           elaborated = lib.systems.elaborate inputBuildPlatform;
         in
         if lib.systems.equals elaborated cfg.hostPlatform then
-          cfg.hostPlatform # make identical, so that `==` equality works; see https://github.com/NixOS/nixpkgs/issues/278001
+          # Make equivalent platforms actually identical, so that `==` equality works.
+          # See https://github.com/NixOS/nixpkgs/issues/278001
+          # NOTE: `==` between platforms was deprecated 2025-02-08.
+          # Users should instead use the `canExecute`, `equals`, or `notEquals`
+          # functions included with platform attrsets or use `lib.systems.equals`.
+          # See https://github.com/NixOS/nixpkgs/pull/380005
+          # TODO: Once users have had chance to migrate, this `apply` function
+          # can be simplified to `lib.systems.elaborate`.
+          cfg.hostPlatform
         else
           elaborated;
       defaultText = lib.literalExpression ''config.nixpkgs.hostPlatform'';
