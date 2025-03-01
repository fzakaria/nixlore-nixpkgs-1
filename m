From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: 24.3-unstable-2024-08-28 -> 25.3
Date: Sat, 01 Mar 2025 21:01:27 +0000
Message-ID: <376421.rc1976490928@nixpkgs.nixlore.dev>
In-Reply-To: <376421.patch.459589da29e5@nixpkgs.nixlore.dev>
References: <376421@nixpkgs.nixlore.dev> <376421.patch.459589da29e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376421#discussion_r1976490928
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -59,15 +55,16 @@ buildPythonApplication rec {
> [...]
>    };
>  
>    patches =
>      [
>        (replaceVars ./0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch {
>          UKIFY = "${systemdForMkosi}/lib/systemd/ukify";
>          PYTHON_PEFILE = "${python3pefile}/bin/python3.12";
> +        NIX_PATH = lib.makeBinPath dependencies;

```suggestion
        NIX_PATH = toString (lib.makeBinPath dependencies);
```
