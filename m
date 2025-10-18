From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Sat, 18 Oct 2025 15:38:56 +0000
Message-ID: <404233.rc2442469490@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2431005501@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2431005501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2442469490
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,139 @@ rec {
> [...]
> -      render =
> +      handlePair =
> +        k: v: if builtins.isList v then builtins.concatMap (handleOption k) v else handleOption k v;
> +
> +      handleOption = k: renderOption (optionFormat k) k;
> +
> +      renderOption =
> +        {

Is there interest in upstreaming the following function, complementing `lib.cli.toGNUCommandLineShell`:

```nix
lib.cli.toGNUCommandLineRawShell = options: arguments:
  toString (lib.cli.toGNUCommandLine options arguments);
```

Unlike `lib.escapeShellArgs`, `toString` allows generating literal strings, while leveraging the highly customizable `lib.cli.toGNUCommandLine` function:

```diff
 pkgs.writeShellApplication [
   text = ''
     ${lib.optionalString cfg.extraFiles ''extra_files="$(get_extra_files)"''}
     ${lib.optionalString cfg.passwordFile ''password_file="$(get_password_file)"''}

-    deploy ${
-      lib.optionalString cfg.extraFiles ''--extra-files "$extra_files"''
-    } ${
-      if cfg.passwordFile then
-        ''--password-file "$password_file"''
-      else
-        "--password-file ${builtins.toFile "password-file" "password"}";
-    }
+    deploy ${
+      lib.cli.toGNUCommandLineRawShell {} {
+        extra-files = if cfg.extraFiles then ''"$extra_files"'' else null;
+
+        password-file =
+          if cfg.passwordFile then
+            ''"$password_file"''
+          else
+            builtins.toFile "password-file" "password";
+      }
+    }
   '';
 }
```

This `lib.cli.toGNUCommandLineRawShell` function drastically simplifies code generation when dealing with many CLI arguments or complex Nix expressions.

Although I planned on upstreaming this function eventually, I thought I might already mention it here. For reference, I am currently using this `lib.cli.toGNUCommandLineRawShell` function in my local (unpublished) NixOS repo. The 
proposed `lib.cli.toGNUCommandLineRawShell` function is likely to change its name and implementation with this PR.
