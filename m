From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Sat, 15 Mar 2025 12:54:06 +0000
Message-ID: <389585.c2726533208@nixpkgs.nixlore.dev>
In-Reply-To: <389585@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#issuecomment-2726533208
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the script, the first impression are: amazing!

One small glitch, I tried to update `charliermarsh.ruff` using the `--system` flag and that doesn't work yet.


```
$ ./result/bin/vscode-extensions-update vscode-extensions.charliermarsh.ruff --system aarch64-darwin
$ ./result/bin/vscode-extensions-update vscode-extensions.charliermarsh.ruff --system aarch64-linux
$ ./result/bin/vscode-extensions-update vscode-extensions.charliermarsh.ruff --system x86_64-darwin
$ ./result/bin/vscode-extensions-update vscode-extensions.charliermarsh.ruff --system x86_64-linux
```

```diff
❯ git diff
diff --git a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
index 6ce15d6426..131ce3245b 100644
--- a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
@@ -11,7 +11,7 @@
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-XRdrZ+NHqtv7KCAvk0PX99SQxVDhdnbNOszqXdTnFnk=";
+          hash = "sha256-I94HOJVRlnnQHm8YjjwWm7pHzajNfyqi6V9d2zFbijE=";
         };
         "x86_64-darwin" = {
           arch = "darwin-x64";
@@ -30,7 +30,7 @@
     {
       name = "ruff";
       publisher = "charliermarsh";
-      version = "2025.14.0";
+      version = "2025.18.0";
     }
     // sources.${stdenvNoCC.system} or (throw "Unsupported system ${stdenvNoCC.system}");
```
