From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/reminders: init module
Date: Mon, 09 Dec 2024 22:16:26 +0000
Message-ID: <363748.patch.b1b419caf8ab@nixpkgs.nixlore.dev>
In-Reply-To: <363748@nixpkgs.nixlore.dev>
References: <363748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363748/commits/b1b419caf8ab6c912d06f0065f762c8df0d3f4fd
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/reminders.nix          | 22 +++++++++++++++++++
 pkgs/by-name/re/reminders/package.nix         |  6 +++++
 4 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/reminders.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 001a0dd2ab6c..ec93e6369563 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -192,6 +192,8 @@
 
 - [LiteLLM](https://github.com/BerriAI/litellm), a LLM Gateway to provide model access, fallbacks and spend tracking across 100+ LLMs. All in the OpenAI format. Available as [services.litellm](#opt-services.litellm.enable).
 
+- [Reminders](https://github.com/remindersdevs/Reminders), an open source reminder tool. Available with [programs.reminders](options.html#opt-programs.reminders.enable).
+
 - [Buffyboard](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/tree/master/buffyboard), a framebuffer on-screen keyboard. Available as [services.buffyboard](option.html#opt-services.buffyboard).
 
 - [KanBoard](https://github.com/kanboard/kanboard), a project management tool that focuses on the Kanban methodology. Available as [services.kanboard](#opt-services.kanboard.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8b85e3ede4c9..0b09607c18ff 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -289,6 +289,7 @@
   ./programs/qt5ct.nix
   ./programs/quark-goldleaf.nix
   ./programs/regreet.nix
+  ./programs/reminders.nix
   ./programs/rog-control-center.nix
   ./programs/rust-motd.nix
   ./programs/ryzen-monitor-ng.nix
diff --git a/nixos/modules/programs/reminders.nix b/nixos/modules/programs/reminders.nix
new file mode 100644
index 000000000000..b15e6220b074
--- /dev/null
+++ b/nixos/modules/programs/reminders.nix
@@ -0,0 +1,22 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.reminders;
+in
+{
+  options.programs.reminders = {
+    enable = lib.mkEnableOption "Reminders, an open source reminder app";
+    package = lib.mkPackageOption pkgs "reminders" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ pluiedev ];
+}
diff --git a/pkgs/by-name/re/reminders/package.nix b/pkgs/by-name/re/reminders/package.nix
index 8c3e747d2368..a2f06e6b5fc0 100644
--- a/pkgs/by-name/re/reminders/package.nix
+++ b/pkgs/by-name/re/reminders/package.nix
@@ -50,6 +50,8 @@ python3.pkgs.buildPythonApplication {
     libsecret
   ];
 
+  strictDeps = true;
+
   dependencies = with python3.pkgs; [
     pygobject3
     msal
@@ -64,6 +66,10 @@ python3.pkgs.buildPythonApplication {
 
   postFixup = ''
     wrapPythonProgramsIn $out/libexec $out $pythonPath
+
+    # We don't want store paths in desktop files
+    desktop-file-edit --set-key Exec --set-value "reminders %U" \
+      $out/share/applications/io.github.remindersdevs.Reminders.desktop
   '';
 
   # NOTE: `postCheck` is intentionally not used here, as the entire checkPhase
