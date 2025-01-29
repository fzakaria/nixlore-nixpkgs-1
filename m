From: "0x5a4" <bej86nug@hhu.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: add fish completions
Date: Wed, 29 Jan 2025 11:52:44 +0000
Message-ID: <377736.patch.30ef33012c02@nixpkgs.nixlore.dev>
In-Reply-To: <377736@nixpkgs.nixlore.dev>
References: <377736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377736/commits/30ef33012c0207a17a88c0c3a9b48a4d22933c2e
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-container-completion.fish           | 27 +++++++++++++++++++
 pkgs/by-name/ni/nixos-container/package.nix   | 26 ++++++++++--------
 2 files changed, 42 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-container/nixos-container-completion.fish

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container-completion.fish b/pkgs/by-name/ni/nixos-container/nixos-container-completion.fish
new file mode 100644
index 000000000000..cafd4dddfbba
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-container/nixos-container-completion.fish
@@ -0,0 +1,27 @@
+set -l containercmds destroy restart start stop terminate status update login root-login run show-ip show-host-key
+set -l subcommands list create $containercmds
+
+complete -c nixos-container -f
+complete -c nixos-container -n "not __fish_seen_subcommand_from $subcommands" -a "$subcommands"
+complete -c nixos-container \
+    -n "__fish_seen_subcommand_from $containercmds" \
+    -n "test 2 -eq (__fish_number_of_cmd_args_wo_opts)" \
+    -a "(nixos-container list)"
+
+# create flags
+for flag in nixos-path system-path config-file;
+    complete -c nixos-container -n "__fish_seen_subcommand_from create" -l $flag -Fr
+end
+
+for flag in config flake ensure-unique-name auto-start bridge port host-address local-address;
+    complete -c nixos-container -n "__fish_seen_subcommand_from create" -l $flag
+end
+
+# update flags
+for flag in nixos-path config-file;
+    complete -c nixos-container -n "__fish_seen_subcommand_from update" -l $flag -Fr
+end
+
+for flag in config flake;
+    complete -c nixos-container -n "__fish_seen_subcommand_from update" -l $flag
+end
diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
index eddcb03f7902..16341e0cb70e 100644
--- a/pkgs/by-name/ni/nixos-container/package.nix
+++ b/pkgs/by-name/ni/nixos-container/package.nix
@@ -1,12 +1,13 @@
-{ replaceVarsWith
-, perl
-, shadow
-, util-linux
-, configurationDirectory ? "/etc/nixos-containers"
-, stateDirectory ? "/var/lib/nixos-containers"
-, nixosTests
+{
+  replaceVarsWith,
+  perl,
+  shadow,
+  util-linux,
+  installShellFiles,
+  configurationDirectory ? "/etc/nixos-containers",
+  stateDirectory ? "/var/lib/nixos-containers",
+  nixosTests,
 }:
-
 replaceVarsWith {
   name = "nixos-container";
   dir = "bin";
@@ -32,10 +33,13 @@ replaceVarsWith {
     };
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
-    t=$out/share/bash-completion/completions
-    mkdir -p $t
-    cp ${./nixos-container-completion.sh} $t/nixos-container
+    installShellCompletion --cmd nixos-container \
+      --bash ${./nixos-container-completion.sh} \
+      --fish ${./nixos-container-completion.fish}
   '';
+
   meta.mainProgram = "nixos-container";
 }
