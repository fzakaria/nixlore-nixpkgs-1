From: "Jermeiah S" <owner@arouzing.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soft-serve: restart trigger added
Date: Mon, 24 Feb 2025 18:22:05 +0000
Message-ID: <384829.patch.30eeb184a729@nixpkgs.nixlore.dev>
In-Reply-To: <384829@nixpkgs.nixlore.dev>
References: <384829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384829/commits/30eeb184a72962d895cb95be9042183b6f08ce27
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously changing configuration did not apply to the running service
requiring it to be restarted manually. This fixes that issue.
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 nixos/modules/services/misc/soft-serve.nix        | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 94e9b434d8a9..88f81e130124 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -505,6 +505,8 @@
 
 - `services.gitea` now supports CAPTCHA usage through the `services.gitea.captcha` variable.
 
+- `services.soft-serve` now restarts upon config change.
+
 - `bind.cacheNetworks` now only controls access for recursive queries, where it previously controlled access for all queries.
 
 - [`services.mongodb.enableAuth`](#opt-services.mongodb.enableAuth) now uses the newer [mongosh](https://github.com/mongodb-js/mongosh) shell instead of the legacy shell to configure the initial superuser. You can configure the mongosh package to use through the [`services.mongodb.mongoshPackage`](#opt-services.mongodb.mongoshPackage) option.
diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
index e9719c02e41e..0c34d27d7542 100644
--- a/nixos/modules/services/misc/soft-serve.nix
+++ b/nixos/modules/services/misc/soft-serve.nix
@@ -59,6 +59,8 @@ in
 
       environment.SOFT_SERVE_DATA_PATH = stateDir;
 
+      restartTriggers = [ configFile ];
+
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
