From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixosTests.installer.switchToFlake: It is probably really stupid
Date: Sun, 28 Jul 2024 11:31:50 +0000
Message-ID: <330623.patch.99f1301be331@nixpkgs.nixlore.dev>
In-Reply-To: <330623@nixpkgs.nixlore.dev>
References: <330623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330623/commits/99f1301be3313c2ba74511ca94d3a9023a9fb97d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may want to clear NIX_PATH when channels are disabled, or maybe
it has to be a separate option.
This is just very frustrating to me.

(cherry picked from commit 3f76dcea9375379a30beb546b72ee02702b7da8f)
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index c026fbd8a814..3a31df775c85 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -392,6 +392,7 @@ let
       #   - the "backdoor" shell is not a proper session and does not have `NIX_PATH=""` set
       #   - seeing no nix path settings at all, Nix loads its hardcoded default value,
       #     which is unfortunately non-empty
+      # Or maybe it's the new default NIX_PATH?? :(
       # with subtest("builtins.nixPath is now empty"):
       #   target.succeed("""
       #     (
