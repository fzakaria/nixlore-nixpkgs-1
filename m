From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rl-2311: Converge with master
Date: Wed, 29 Nov 2023 17:57:46 +0000
Message-ID: <270990.patch.4a955d6dffc5@nixpkgs.nixlore.dev>
In-Reply-To: <270990@nixpkgs.nixlore.dev>
References: <270990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270990/commits/4a955d6dffc5b08b21859b2a4b191fdb7c440c63
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed in the 23.11 release meeting
---
 .../manual/release-notes/rl-2311.section.md   | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index ba4e4f12e875..09563ddb451f 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -728,12 +728,6 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   no longer have any effect. Refer to [PR
   #244941](https://github.com/NixOS/nixpkgs/pull/244941) for more details.
 
-- Apptainer/Singularity now defaults to using `"$out/var/lib"` for the `LOCALSTATEDIR` configuration option instead of the top-level `"/var/lib"`. This change impacts the `SESSIONDIR` (container-run-time mount point) configuration, which is set to `$LOCALSTATEDIR/<apptainer or singularity>/mnt/session`. This detaches the packages from the top-level directory, rendering the NixOS module optional.
-
-  The default behavior of the NixOS module `programs.singularity` stays unchanged. We add a new option `programs.singularity.enableExternalSysConfDir` (default to `true`) to specify whether to set the top-level `"/var/lib"` as `LOCALSTATEDIR` or not.
-
-- DocBook option documentation is no longer supported, all module documentation now uses markdown.
-
 - `jq` was updated to v1.7. This is its [first release in 5
   years](https://github.com/jqlang/jq/releases/tag/jq-1.7).
 
@@ -748,6 +742,9 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   [`builtins.foldl'`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-foldl')
   instead.
 
+-  Now `magma` defaults to `magma-hip` instead of `magma-cuda`. It also
+   respects the `config.cudaSupport` and `config.rocmSupport` options.
+
 - The MariaDB C client library was upgraded from v3.2.x to v3.3.x. Refer to the
   [upstream release
   notes](https://mariadb.com/kb/en/mariadb-connector-c-33-release-notes/) for
@@ -820,6 +817,18 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   now. This is for better heat moderation. To get the upstream defaults you may
   disable this.
 
+- Apptainer/Singularity defaults to using `"$out/var/lib"` for the
+  `LOCALSTATEDIR` configuration option instead of the top-level `"/var/lib"`
+  now. This change impacts the `SESSIONDIR` (container-run-time mount point)
+  configuration, which is set to `$LOCALSTATEDIR/<apptainer or
+  singularity>/mnt/session`. This detaches the packages from the top-level
+  directory, rendering the NixOS module optional.
+
+  The default behavior of the NixOS module `programs.singularity` stays
+  unchanged. We add a new option
+  `programs.singularity.enableExternalSysConfDir` (default to `true`) to
+  specify whether to set the top-level `"/var/lib"` as `LOCALSTATEDIR` or not.
+
 - The `services.sslh` module has been updated to follow [RFC
   0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).
   As such, several options have been moved to the freeform attribute set
@@ -888,11 +897,6 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   electron-builder will fail to build and need to be adjusted by changing `lib`
   to `libexec`.
 
--  Now `magma` defaults to `magma-hip` instead of `magma-cuda`. It also
-   respects the `config.cudaSupport` and `config.rocmSupport` options.
-
-- The `extend` function of `llvmPackages` has been removed due it coming from the `tools` attrset thus only extending the `tool` attrset. A possible replacement is to construct the set from `libraries` and `tools`, or patch nixpkgs.
-
 ### New Services {#sec-release-23.11-nixos-new-services}
 
 - [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server
