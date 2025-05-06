From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/84] home-assistant-custom-components.miele: drop
Date: Tue, 06 May 2025 14:23:21 +0000
Message-ID: <404653.patch.7f4883ac0e06@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653/commits/7f4883ac0e06ab5ca218d2c6c0294b8dd370a577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has become a core component.
---
 .../custom-components/miele/package.nix       | 33 -------------------
 1 file changed, 33 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/miele/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/miele/package.nix b/pkgs/servers/home-assistant/custom-components/miele/package.nix
deleted file mode 100644
index 7732aad2891f..000000000000
--- a/pkgs/servers/home-assistant/custom-components/miele/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  flatdict,
-  pymiele,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "astrandb";
-  domain = "miele";
-  version = "2025.1.1";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = domain;
-    tag = "v${version}";
-    hash = "sha256-TShy2q3gKqTgRU3u4Wp7zQjzhEogqUVip8EkH8XIYw8=";
-  };
-
-  dependencies = [
-    flatdict
-    pymiele
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/astrandb/miele/releases/tag/v${version}";
-    description = "Modern integration for Miele devices in Home Assistant";
-    homepage = "https://github.com/astrandb/miele";
-    maintainers = with maintainers; [ jamiemagee ];
-    license = licenses.mit;
-  };
-}
