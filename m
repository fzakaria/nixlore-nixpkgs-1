From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.compiledb: move to pkgs/by-name
Date: Sun, 15 Dec 2024 17:14:32 +0000
Message-ID: <365250.rc1885771406@nixpkgs.nixlore.dev>
In-Reply-To: <365250.patch.100a5e4fe826@nixpkgs.nixlore.dev>
References: <365250@nixpkgs.nixlore.dev> <365250.patch.100a5e4fe826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365250#discussion_r1885771406
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiledb/package.nix b/pkgs/by-name/co/compiledb/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Tool for generating Clang's JSON Compilation Database files";
> +    mainProgram = "compiledb";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
Per https://github.com/nickdiego/compiledb/blob/b615d526019c7b809882090ea7eaff85423f2b13/compiledb/parser.py#L8-L11 and LICENSE combined
