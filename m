From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Sat, 28 Dec 2024 02:44:04 +0000
Message-ID: <368404.rc1898779288@nixpkgs.nixlore.dev>
In-Reply-To: <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898779288
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru = {
> +    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
> +      nixos = nixosTests.terminal-emulators.ghostty;

Missing the second part of the previous patch

```diff
diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index 1affcbf3c8f7..3fc820d3ac8b 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -44,6 +44,8 @@ let

     germinal.pkg = p: p.germinal;

+    ghostty.pkg = p: p.ghostty;
+
     gnome-terminal.pkg = p: p.gnome-terminal;

     guake.pkg = p: p.guake;
```
