From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flent: convert to unittestCheckHook and add passthru.updateScript
Date: Thu, 05 Dec 2024 23:25:00 +0000
Message-ID: <361633.rc1872301633@nixpkgs.nixlore.dev>
In-Reply-To: <361633.patch.f9224197450f@nixpkgs.nixlore.dev>
References: <361633@nixpkgs.nixlore.dev> <361633.patch.f9224197450f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361633#discussion_r1872301633
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
> @@ -56,11 +43,14 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  passthru.updateScript = nix-update-script { };
>    meta = {
>      description = "FLExible Network Tester";
>      homepage = "https://flent.org";
>      license = lib.licenses.gpl3;
>      maintainers = with lib.maintainers; [ mmlb ];
>      mainProgram = "flent";
> +    platforms = lib.platforms.all;

```suggestion
```
`buildPythonApplication` already [sets](https://github.com/NixOS/nixpkgs/blob/61194a6d4b7dc5fb8faf8aaa4f802a7063bbe774/pkgs/development/interpreters/python/mk-python-derivation.nix#L328) a proper default
