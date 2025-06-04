From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/networking: deprecate networking.extraHosts and show eval warning
Date: Wed, 04 Jun 2025 14:29:39 +0000
Message-ID: <413925.patch.8005d4913f13@nixpkgs.nixlore.dev>
In-Reply-To: <413925@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925/commits/8005d4913f13de407e233ff343f230d2b2b73fb9
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set it for removal in 26.05 so people are forced to use it.

Usage and occurances in tests on Nixpkgs can be migrated in seperate PRs.

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 3 +++
 nixos/modules/config/networking.nix               | 9 +++++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index fa08bb988f7e..724119b801fa 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -46,5 +46,8 @@
 
 - `services.dnscrypt-proxy2` gains a `package` option to specify dnscrypt-proxy package to use.
 
+- [](#opt-networking.extraHosts) has been deprecated in favor of [](#opt-networking.hosts) and is set to be removed in 26.05 release.
+  This allows easier mapping of IP addresses to hostnames.
+
 - `amdgpu` kernel driver overdrive mode can now be enabled by setting [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable) and customized through [hardware.amdgpu.overdrive.ppfeaturemask](#opt-hardware.amdgpu.overdrive.ppfeaturemask).
   This allows for fine-grained control over the GPU's performance and maybe required by overclocking softwares like Corectrl and Lact. These new options replace old options such as {option}`programs.corectrl.gpuOverclock.enable` and {option}`programs.tuxclocker.enableAMD`.
diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 7c2b42aeffae..5efcd4a00bb4 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -53,11 +53,20 @@ in
 
     networking.extraHosts = lib.mkOption {
       type = lib.types.lines;
+      # TODO: Remove this 26.05 to force people to migrate to networking.hosts
+      apply =
+        v:
+        lib.warnIf (v != "")
+          "networking.extraHosts has been deprecated in favor of networking.hosts and is set to be removed in 26.05"
+          v;
       default = "";
       example = "192.168.0.1 lanlocalhost";
       description = ''
         Additional verbatim entries to be appended to {file}`/etc/hosts`.
         For adding hosts from derivation results, use {option}`networking.hostFiles` instead.
+        ::: {.note}
+        This option has been deprecated in favor of {option}`networking.hosts`.
+        :::
       '';
     };
 
