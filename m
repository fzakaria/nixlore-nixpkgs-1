From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 25 Sep 2024 23:16:15 +0000
Message-ID: <339384.rc1776091030@nixpkgs.nixlore.dev>
In-Reply-To: <339384.patch.4cc4fd6ff1b9@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev> <339384.patch.4cc4fd6ff1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#discussion_r1776091030
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -40,11 +40,22 @@ in buildNpmPackage rec {
> [...]
> +    # The native messaging manifest file (com.8bit.bitwarden.json) and
> +    # the generated autostart desktop entry need to have the path to
> +    # bitwarden-desktop, but since we use our own electron,
> +    # app.getPath("exe") == argv[0] => just electron.
> +    # This replaces all instances of app.getPath("exe") with the path
> +    # to our wrapper script.
> +    pushd apps/desktop/src/
> +    find . -type f -name '*.ts' -exec sed -i "s|app.getPath(\"exe\")|\"$out/bin/bitwarden\"|" {} \;

This feels brittle.

I wonder, if you apply the below patch, is this still needed? Reason being that I *think* this makes the `--inherit-argv0` actually have an effect, and I suspect may mean `getPath('exe')` will be the wrapper instead of the electron.

```diff
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 104abfb85505..11373f398978 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -10,8 +10,8 @@
 , gtk3
 , jq
 , libsecret
+, makeBinaryWrapper
 , makeDesktopItem
-, makeWrapper
 , napi-rs-cli
 , nix-update-script
 , nodejs_20
@@ -78,7 +78,7 @@ in buildNpmPackage rec {
     cargo
     copyDesktopItems
     jq
-    makeWrapper
+    makeBinaryWrapper
     napi-rs-cli
     pkg-config
     (python3.withPackages (ps: with ps; [ setuptools ]))
```
