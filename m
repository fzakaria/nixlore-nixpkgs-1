From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.systems.elaborate: add `equals` and `notEquals` attrs
Date: Fri, 07 Feb 2025 06:04:23 +0000
Message-ID: <380005.patch.20dc31e0875b@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005/commits/20dc31e0875b70fe30a6eda67e2fc483445ff192
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows replacing `lib.systems.equals foo bar` with `foo.equals bar`.

This is useful when `lib` isn't readily available, and is often less
verbose.
---
 lib/systems/default.nix | 4 ++++
 lib/tests/systems.nix   | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ce257d5307b6..e765d3056727 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -531,6 +531,10 @@ let
               "-uefi"
             ];
           };
+        }
+        // {
+          equals = equals final;
+          notEquals = platform: !final.equals platform;
         };
     in
     assert final.useAndroidPrebuilt -> final.isAndroid;
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 236ee20727e6..c481d621400c 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -274,6 +274,8 @@ lib.runTests (
                 canExecute = null;
                 emulator = null;
                 emulatorAvailable = null;
+                equals = null;
+                notEquals = null;
                 staticEmulatorAvailable = null;
                 isCompatible = null;
               } ? ${platformAttrName};
