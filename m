From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Sat, 07 Dec 2024 12:00:05 +0000
Message-ID: <347776.c2525086493@nixpkgs.nixlore.dev>
In-Reply-To: <347776@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#issuecomment-2525086493
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ein-shved Necroing this to ask, before I create a new issue: I can't get this to work with addons that are packaged as Macros. I tried it with a local macro as follows:

```nix
freecad.customize {
  modules = [
    (lib.fileset.toSource {
      root = ../../freecad-macro;
      fileset = ../../freecad-macro/exportmultiple.FCMacro;
    })
  ];
}
```

I confirmed the wrapper did add the extra module-path argument:

```sh
#! /nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash -e
exec -a "$0" "/nix/store/can425gh64qh656q84r3szls4p35l2f5-freecad-1.0.0/bin/FreeCAD"  --module-path /nix/store/960cwkfymn2y4x892pr79fn7mff409p4-source "$@"
```

Yet, FreeCAD does not pick up the macro, either as a user macro or a system macro (which I checked in `Toolbar > Macro > Macros...`).

Checking the existing functionality, FreeCAD does search a specific directory for system-installed macros, as described here: https://wiki.freecad.org/Std_DlgMacroExecute#System_macros

In my tests, using `freecad.customize`, the output of `App.getHomePath()` still points to the Nix store path of the unwrapped FreeCAD program. This means that I can't add the directory myself without having to rebuild the entire program, so I think it could be in need of some similar patching like what you did for modules, to add extra macro paths from the command line.

Since you have already familiarized yourself with the module loading code, do you figure it would be a lot of work to add a similar patch for macros?

EDIT: For reference, the macro I'm testing with is available as a Gist here: https://gist.github.com/jmickelin/1e89a506da0de59cff3a530af34efd2e
