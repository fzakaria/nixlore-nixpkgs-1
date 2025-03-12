From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.findpython: add nixpkgs python to list of python_cmds
Date: Wed, 12 Mar 2025 06:13:45 +0000
Message-ID: <387365.rc1990676995@nixpkgs.nixlore.dev>
In-Reply-To: <387365.patch.e9b2dfbb550b@nixpkgs.nixlore.dev>
References: <387365@nixpkgs.nixlore.dev> <387365.patch.e9b2dfbb550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387365#discussion_r1990676995
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1123,6 +1123,15 @@ let
> [...]
>      });
> 
> +    findpython = old.findpython.overrideAttrs (attrs: {
> +      postPatch = ''
> +        substituteInPlace "R/find_python_cmd.r" \
> +          --replace-fail "python_cmds[which(python_cmds != \"\")]" \
> +          "python_cmds <- c(file.path(\"${lib.getBin pkgs.python3}\", \"bin\", \"python3\"), python_cmds)
> +           python_cmds[which(python_cmds != \"\")]"

```suggestion
        substituteInPlace "R/find_python_cmd.r" \
          --replace-fail 'python_cmds[which(python_cmds != "")]' \
          'python_cmds <- c(file.path("${lib.getBin pkgs.python3}", "bin", "python3"), python_cmds)
           python_cmds[which(python_cmds != "")]'
```
