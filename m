From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_13.hook: disable progress output
Date: Wed, 24 Jul 2024 03:09:34 +0000
Message-ID: <329565.patch.d118df3f8dc8@nixpkgs.nixlore.dev>
In-Reply-To: <329565@nixpkgs.nixlore.dev>
References: <329565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329565/commits/d118df3f8dc8c6eac6b72a424e2cec87f47863b7
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The progress output is not printed in a readable manner in a nix build.
Passing `--color off` disables it during builds.
---
 pkgs/development/compilers/zig/0.13/hook.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/zig/0.13/hook.nix b/pkgs/development/compilers/zig/0.13/hook.nix
index a56b1a21e961..2d379f1b7caf 100644
--- a/pkgs/development/compilers/zig/0.13/hook.nix
+++ b/pkgs/development/compilers/zig/0.13/hook.nix
@@ -18,6 +18,7 @@ makeSetupHook {
     zig_default_flags = [
       "-Dcpu=baseline"
       "--release=safe"
+      "--color off" # Turn off progress output
     ];
   };
 
