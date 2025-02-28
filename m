From: "Iron-E" <36409591+Iron-E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-icon-theme: lowercase `colorVariants` when passed to install.sh
Date: Fri, 28 Feb 2025 18:04:56 +0000
Message-ID: <385855.patch.115ff573da79@nixpkgs.nixlore.dev>
In-Reply-To: <385855@nixpkgs.nixlore.dev>
References: <385855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385855/commits/115ff573da792c4e93735b47961bf6ef4727887c
X-GitHub-Login: Iron-E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to overlay this package and customize the `colorVariants`, the build fails. For example, this overlay:


```nix
vimix-icon = variant: prev.vimix-icon-theme.override { colorVariants = [variant]; };

```

Results in:

```
error: builder for '/nix/store/6kvvwn2yhmbqgvm66jgr684sc34jbf7q-vimix-icon-theme-2025.02.10.drv' failed with exit code 1;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fj2xx34nlbq6g5sbnbxvkjiajp78aa30-source
       > source root is source
       > Running phase: patchPhase
       > patching script interpreter paths in install.sh
       > install.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > ERROR: Unrecognized installation option 'Beryl'.
       > Try './install.sh -h' for more information.
```


This seems to be due to https://github.com/vinceliuice/Vimix-icon-theme/commit/4dae8dfe14b41a1313a9fdc4c72c3a2b4950e173
---
 pkgs/by-name/vi/vimix-icon-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vimix-icon-theme/package.nix b/pkgs/by-name/vi/vimix-icon-theme/package.nix
index eefc7aed915a..43f0f2d2b345 100644
--- a/pkgs/by-name/vi/vimix-icon-theme/package.nix
+++ b/pkgs/by-name/vi/vimix-icon-theme/package.nix
@@ -61,7 +61,7 @@ lib.checkListOfEnum "${pname}: color variants"
       runHook preInstall
 
       ./install.sh \
-        ${if colorVariants != [ ] then builtins.toString colorVariants else "-a"} \
+        ${if colorVariants != [ ] then builtins.toString (map lib.strings.toLower colorVariants) else "-a"} \
         -d $out/share/icons
 
       # replace duplicate files with symlinks
