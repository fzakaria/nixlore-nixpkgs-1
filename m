From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages.luarocks: 3.11.1-1 -> 3.12.0
Date: Sun, 08 Jun 2025 19:54:44 +0000
Message-ID: <414504.rc2134812559@nixpkgs.nixlore.dev>
In-Reply-To: <414504.patch.130e159fbd18@nixpkgs.nixlore.dev>
References: <414504@nixpkgs.nixlore.dev> <414504.patch.130e159fbd18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414504#discussion_r2134812559
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -107,6 +109,9 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake
>    ];
>  
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/luarocks";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/luarocks";
  versionCheckProgramArg = "--version";
```
This prevents the hook from trying `--help` first.
