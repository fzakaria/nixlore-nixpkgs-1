From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix plugins.addPlugins
Date: Mon, 16 Jun 2025 12:11:14 +0000
Message-ID: <417186.rc2149856811@nixpkgs.nixlore.dev>
In-Reply-To: <417186.patch.74e398442f2b@nixpkgs.nixlore.dev>
References: <417186@nixpkgs.nixlore.dev> <417186.patch.74e398442f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417186#discussion_r2149856811
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
> @@ -137,6 +137,11 @@ in
>              for exe in $out/bin/${meta.mainProgram}*; do
>                if [[ -x "$exe" ]]; then
>                  substituteInPlace $(realpath "$exe") --replace-warn '${ide.outPath}' $out
> +
> +                sh_file="$(realpath "$exe").sh"
> +                if [[ -f "$sh_file" ]]; then
> +                  substituteInPlace "$sh_file" --replace-warn '${ide.outPath}' $out
> +                fi

Thanks for figuring this out. Based on your findings, I was able to come up with what I believe is a better fix:

```diff
diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index ac869254637e..86efec069f95 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -134,14 +134,9 @@ in
               fi
             done
 
-            for exe in $out/bin/${meta.mainProgram}*; do
-              if [[ -x "$exe" ]]; then
-                substituteInPlace $(realpath "$exe") --replace-warn '${ide.outPath}' $out
-
-                sh_file="$(realpath "$exe").sh"
-                if [[ -f "$sh_file" ]]; then
-                  substituteInPlace "$sh_file" --replace-warn '${ide.outPath}' $out
-                fi
+            for exe in $out/${rootDir}/bin/*; do
+              if [ -x "$exe" ] && ( file "$exe" | grep -q 'text' ); then
+                substituteInPlace "$exe" --replace-quiet '${ide}' $out
               fi
             done
           )
```

I think this gets closer to the root cause. Instead of looking at the symlinks in `$out/bin`, the idea is to look at each shell script in `$out/idea-community/bin`.

The only ugly part of my solution is that we need to read each exe using `file`, to check if it is an ELF binary or a text shell-script. That's because `substituteInPlace` throws when the file is a binary file that contains unexpected bytes, such as `'\0'`.

Ideally, we'd also have a test derivation that checks `addPlugins` produces something that can build, however I don't want to block this PR on that as this issue will be affecting a number of users and a test can be added at any point.
