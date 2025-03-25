From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: simplify auto-non-generated using `lib.pipe`
Date: Tue, 25 Mar 2025 17:56:46 +0000
Message-ID: <393152.rc2012646337@nixpkgs.nixlore.dev>
In-Reply-To: <393152.rc2012637083@nixpkgs.nixlore.dev>
References: <393152@nixpkgs.nixlore.dev> <393152.rc2012637083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393152#discussion_r2012646337
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
> @@ -33,9 +33,15 @@ let
> [...]
>    nonGeneratedPlugins =
>      self: super:
> -    lib.mapAttrs (name: _: callPackage (./non-generated + "/${name}") { }) (
> -      lib.filterAttrs (name: type: type == "directory") (builtins.readDir ./non-generated)
> -    );
> +    let
> +      nonGenerated = ./non-generated;
> +      call = name: callPackage (nonGenerated + "/${name}") { };

Do you prefer:

```diff
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 0fa6e19e3159..b9b1b049accc 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -33,14 +33,10 @@ let
 
   nonGeneratedPlugins =
     self: super:
-    let
-      nonGenerated = ./non-generated;
-      call = name: callPackage (nonGenerated + "/${name}") { };
-    in
-    lib.pipe nonGenerated [
+    lib.pipe ./non-generated [
       builtins.readDir
       (lib.filterAttrs (_: type: type == "directory"))
-      (builtins.mapAttrs (name: _: call name))
+      (builtins.mapAttrs (name: _: callPackage (./non-generated + "/${name}") { }))
     ];
 
   plugins = callPackage ./generated.nix {
```

?

---

My thought process was having the `call` binding defined in a `let..in` block kept the line length and per-line complexity low on the `mapAttrs` line.

I was also kinda imagining that down the line a scoped `callPackage` or a `callPackageWith` (custom auto-args) might end up being used for calling vim plugins, and having a separate binding would make that easier to implement neatly.

---

I'm happy to change to whichever style you prefer.
