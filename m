From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Mon, 19 Oct 2026 13:24:43 +0000
Message-ID: <388939.rc4314340616@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc3711507556@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc3711507556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r4314340616
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/package.nix b/pkgs/by-name/po/postal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    owner = "postalserver";
> +    repo = "postal";
> +    tag = version;
> +    hash = "sha256-x00TGhJJRUoe/lPVPBDicZ+La1FU7OxkPUba/0/tx0I=";
> +  };
> +
> +  rubyEnv = bundlerEnv rec {
> +    name = "postal-env-${version}";

This breaks the build, its seems to search for a gem with the given `pname`:

```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'postal-3.3.7'
         whose name attribute is located at /path/to/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildPhase' of derivation 'postal-3.3.7'
         at /path/to/nixpkgs/pkgs/by-name/po/postal/package.nix:44:3:
           43|
           44|   buildPhase = ''
             |   ^
           45|     runHook preBuild

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: bundlerEnv: gem postal-env not found
```
