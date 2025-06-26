From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Thu, 26 Jun 2025 09:33:20 +0000
Message-ID: <420068.rc2168637056@nixpkgs.nixlore.dev>
In-Reply-To: <420068.rc2168552133@nixpkgs.nixlore.dev>
References: <420068@nixpkgs.nixlore.dev> <420068.rc2168552133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068#discussion_r2168637056
X-GitHub-Login: MattSturgeon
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

Thanks. I didn't have access to a Darwin machine, so I wasn't sure if it was a build-time error or a runtime error... Sometimes _running_ a package in the build sandbox behaves differently to running the final package in a normal environment.

I take it there's no way to fix this in the grammar package? I notice you set the variable in preConfigure, so I assumed the idea was the `configure` script would hard-code the library linking so that downstream packages wouldn't need to handle it manually.
