From: "FlafyDev" <flafyarazi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: fix version
Date: Fri, 20 Oct 2023 15:37:33 +0000
Message-ID: <262320.patch.8e0b306c82e4@nixpkgs.nixlore.dev>
In-Reply-To: <262320@nixpkgs.nixlore.dev>
References: <262320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262320/commits/8e0b306c82e44cb072d621375ac24d4370b8808e
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In commit 6cecfa12b554955b0e837b9efa391b9787bf64aa the ability to do `pkgs.flutter.version` was removed

I assume this was not intended, so this commit brings it back.
---
 pkgs/development/compilers/flutter/wrapper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 47b64fe47401..f525bcc7ab31 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -177,6 +177,7 @@ in
     ++ lib.optionals supportsLinuxDesktop [ glib wrapGAppsHook ];
 
   passthru = flutter.passthru // {
+    inherit (flutter) version;
     unwrapped = flutter;
     inherit engineArtifacts;
   };
