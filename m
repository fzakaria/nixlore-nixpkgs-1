From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matomo: mark 4.x as EOL
Date: Thu, 12 Dec 2024 15:42:21 +0000
Message-ID: <364633.patch.4854ac767d79@nixpkgs.nixlore.dev>
In-Reply-To: <364633@nixpkgs.nixlore.dev>
References: <364633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364633/commits/4854ac767d7900039d1bf6cf446cfa95b6344af1
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 pkgs/servers/web-apps/matomo/default.nix          | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 15dbea0b1283..378c9c21a36b 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -252,6 +252,8 @@
 
 - `grafana` has been updated to version 11.3. This version doesn't support setting `http_addr` to a hostname anymore, an IP address is expected.
 
+- `matomo` 4.x reached end of life on December 19, 2024. It is recommended to upgrade to `matomo_5`.
+
 - `deno` has been updated to Deno 2, which has breaking changes.
   See the [migration guide](https://docs.deno.com/runtime/reference/migration_guide/) for details.
 
diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index 36c1aeef90d1..c333062d3d5e 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -138,6 +138,7 @@ let
             boozedog
           ]
           ++ teams.flyingcircus.members;
+        knownVulnerabilities = lib.optional (lib.versionOlder finalAttrs.version "5.0") "Support for Matomo 4 ended on 2024-12-19. It is recommended to upgrade to `matomo_5` instead.";
       };
     });
 in
