From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Mon, 27 May 2024 05:12:37 +0000
Message-ID: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update R and rPackages. 

Hydra: https://hydra.nixos.org/jobset/nixpkgs/r-updates

nixpkgs-review:

```
7 packages failed to build:
cantor jasp-desktop labplot python311Packages.rpy2 python311Packages.rpy2.dist sage sageWithDoc

41 packages built:
R R.tex diffoscope diffoscope.dist diffoscope.man jetbrains.dataspell ocamlPackages.ocaml-r postgresql12JitPackages.plr postgresql12Packages.plr postgresql13JitPackages.plr postgresql13Packages.plr postgresql14JitPackages.plr postgresql14Packages.plr postgresql15JitPackages.plr postgresql15Packages.plr postgresql16JitPackages.plr postgresql16Packages.plr python311Packages.cnvkit python311Packages.cnvkit.dist python311Packages.radian python311Packages.radian.dist python311Packages.rchitect python311Packages.rchitect.dist python312Packages.cnvkit python312Packages.cnvkit.dist python312Packages.radian python312Packages.radian.dist python312Packages.rchitect python312Packages.rchitect.dist python312Packages.rpy2 python312Packages.rpy2.dist quarto rWrapper radianWrapper rstudio rstudio-server rstudioServerWrapper rstudioWrapper spark spark_3_4 vscode-extensions.reditorsupport.r
```

`jasp-desktop` has warnings being elevated to errors, e.g.,:
```
jaspObject.cpp:508:25: error: format not a string literal and no format arguments [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security8;;]
  508 |                 Rf_error(("nested key \"" + nestedKeyToString(nestedKey, "$") + "\"does not exist in the options!").c_str());
```
There doesn't seem to be a newer jasp to bump to, so we could disable format security for the moment. @TomaSajt 

Sage is blocked by `python3Packages.rpy2`, which is failing using 3.11 during testing due to a segfault. This segfault does not happen with python 3.12. Any suggestions @joelmo? Sage builds fine when disabling tests so this is the only problem to resolve for sage.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315015
base-commit: 5ceeafa47de0b2e842354147fafc39d567e4cd9c
