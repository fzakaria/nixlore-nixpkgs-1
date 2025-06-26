From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Thu, 26 Jun 2025 08:52:04 +0000
Message-ID: <420068.rc2168552133@nixpkgs.nixlore.dev>
In-Reply-To: <420068.patch.3b73f62fed82@nixpkgs.nixlore.dev>
References: <420068@nixpkgs.nixlore.dev> <420068.patch.3b73f62fed82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068#discussion_r2168552133
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/keymap";
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = [ "DYLD_LIBRARY_PATH" ];
> +
> +  env = lib.optionalAttrs stdenv.buildPlatform.isDarwin {
> +    DYLD_LIBRARY_PATH = tree-sitter-native.builtGrammars.tree-sitter-devicetree;
> +  };

setting things in `env` only affect build time environment, we want to wrap the program so macOS dyld can find the library at runtime

```suggestion
  makeWrapperArgs = [
    "--prefix"
    (if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH")
    ":"
    tree-sitter-native.builtGrammars.tree-sitter-devicetree
  ];
```
