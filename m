From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:14:32 +0000
Message-ID: <350736.rc1814401268@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814193983@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814193983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814401268
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +  jdk-bootstrap' = jdk-bootstrap.override {
> +    # when building a headless jdk, also bootstrap it with a headless jdk
> +    gtkSupport = !headless;
> +  };
> +in
> +
> +assert lib.assertMsg (lib.pathExists sourceFile)
> +  "OpenJDK ${featureVersion} is not a supported version";

Lazy evaluation means that the `assert` is the first thing to be evaluated:

```
emily@yuyuko ~/D/nixpkgs ((afb8cd5d))> nix repl -f .
Nix 2.24.9
Type :? for help.
Loading installable ''...
Added 22519 variables.
nix-repl> :b callPackage ./pkgs/development/compilers/openjdk/generic.nix { featureVersion = "123"; } 
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/emily/Developer/nixpkgs/lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /Users/emily/Developer/nixpkgs/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: OpenJDK 123 is not a supported version
```
