From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns: python3Packages.callPackage -> callPackage, octodns-providers.*: autocall using octodns' python
Date: Mon, 28 Apr 2025 20:35:02 +0000
Message-ID: <402602.rc2064549393@nixpkgs.nixlore.dev>
In-Reply-To: <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
References: <402602@nixpkgs.nixlore.dev> <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402602#discussion_r2064549393
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
> @@ -1,26 +1,28 @@
> [...]
> +  octodns,
> +}:
> +let
> +  # Export `python` with `octodns` as a module for `octodns-providers`.
> +  python = python3.override {
> +    self = python3;
> +    packageOverrides = final: prev: {
> +      octodns = python3Packages.toPythonModule octodns;

```suggestion
      octodns = final.toPythonModule octodns;
```
