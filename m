From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox, thunderbird: mark wrapped derivations as linux only
Date: Sun, 26 Jan 2025 01:02:45 +0000
Message-ID: <376849.patch.179f34cbf1e5@nixpkgs.nixlore.dev>
In-Reply-To: <376849@nixpkgs.nixlore.dev>
References: <376849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376849/commits/179f34cbf1e5442ed761c2147ed7059a2421e0e9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper is not compatible with Darwin. Making the wrapper work on
the platform is not simple because MacOS bundles don't allow a simple
wrapper script as a substitute for an app entrypoint.
---
 doc/packages/firefox.section.md                           | 4 ++++
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/doc/packages/firefox.section.md b/doc/packages/firefox.section.md
index 46bc0457a3dc..962b7ec72dfa 100644
--- a/doc/packages/firefox.section.md
+++ b/doc/packages/firefox.section.md
@@ -2,6 +2,10 @@
 
 ## Build wrapped Firefox with extensions and policies {#build-wrapped-firefox-with-extensions-and-policies}
 
+:::{.note}
+The wrapper is not available on macOS.
+:::
+
 The `wrapFirefox` function allows to pass policies, preferences and extensions that are available to Firefox. With the help of `fetchFirefoxAddon` this allows to build a Firefox version that already comes with add-ons pre-installed:
 
 ```nix
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 550685de16a3..4ac17322e2b2 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -469,6 +469,7 @@ let
         mainProgram = launcherName;
         hydraPlatforms = [];
         priority = (browser.meta.priority or lib.meta.defaultPriority) - 1; # prefer wrapper over the package
+        platforms = lib.lists.remove lib.platforms.darwin browser.meta.platforms;
       };
     });
 in lib.makeOverridable wrapper
