From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.2.1 -> 6.2.1.1
Date: Wed, 16 Oct 2024 19:45:14 +0000
Message-ID: <349121.patch.da28ce80c0d8@nixpkgs.nixlore.dev>
In-Reply-To: <349121@nixpkgs.nixlore.dev>
References: <349121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349121/commits/da28ce80c0d8143b19be461d7ebad4cb42c2fdd1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hot fixes, come get your piping hot fixes
---
 pkgs/kde/generated/sources/plasma.json               | 12 ++++++------
 .../plasma/plasma-workspace/dependency-paths.patch   |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 03bc77789af6..4f032415a082 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -130,9 +130,9 @@
     "hash": "sha256-/L3qETy8AqWynHrVApoLxwXctp+3TTojZDfUebwrV2c="
   },
   "kwin": {
-    "version": "6.2.1",
-    "url": "mirror://kde/stable/plasma/6.2.1/kwin-6.2.1.tar.xz",
-    "hash": "sha256-R4pl0v2xeMHx4kzwy5spDirjfFeP2JwHjDORwz+JU50="
+    "version": "6.2.1.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kwin-6.2.1.1.tar.xz",
+    "hash": "sha256-Qqc6q2yExt/NdhNoajmkkDIMadbVk6PEwkV4xioZIeg="
   },
   "kwrited": {
     "version": "6.2.1",
@@ -270,9 +270,9 @@
     "hash": "sha256-oKvYKyCe27g7Qx+GN2R4nGtS4WoXp3fA+Oz0rtWRFPw="
   },
   "plasma-workspace": {
-    "version": "6.2.1",
-    "url": "mirror://kde/stable/plasma/6.2.1/plasma-workspace-6.2.1.tar.xz",
-    "hash": "sha256-eKrVJIqTcaYHYLyz/HMsGWKqjGNLQkhHZJaJn4FUwi4="
+    "version": "6.2.1.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-workspace-6.2.1.1.tar.xz",
+    "hash": "sha256-9tzQxRlttLYRsUPQUNwNYqMFxIlO/sEFzRz+jNnQ1QY="
   },
   "plasma-workspace-wallpapers": {
     "version": "6.2.1",
diff --git a/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch b/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch
index 62661da5165e..d84e6dda7278 100644
--- a/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch
+++ b/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch
@@ -135,13 +135,13 @@ index 4d31c6f408..17418b1ff7 100644
      }
      return p;
 diff --git a/startkde/systemd/plasma-ksplash-ready.service.in b/startkde/systemd/plasma-ksplash-ready.service.in
-index 0bd88e6c92..eb1e304d37 100644
+index 1e903130a9..1d807a8526 100644
 --- a/startkde/systemd/plasma-ksplash-ready.service.in
 +++ b/startkde/systemd/plasma-ksplash-ready.service.in
 @@ -6,5 +6,5 @@ PartOf=graphical-session.target
  
  [Service]
  Type=oneshot
--ExecStart=dbus-send --session  --reply-timeout=1 --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
-+ExecStart=@dbus-send@ --session  --reply-timeout=1 --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
+-ExecStart=dbus-send --session --reply-timeout=1 --type=method_call --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
++ExecStart=@dbus-send@ --session --reply-timeout=1 --type=method_call --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
  Slice=session.slice
