From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Sun, 27 Jul 2025 04:15:07 +0000
Message-ID: <423177.rc2233640507@nixpkgs.nixlore.dev>
In-Reply-To: <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2233640507
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    # Remove the `SCRIPT_PATH` variable definition from `gogh.sh`,
> +    # see `makeWrapperArgs`: `--set SCRIPT_PATH "$out/lib"` in `postInstall`
> +    sed -i '/^SCRIPT_PATH=/d' gogh.sh
> +
> +    patchShebangs .
> +
> +    substituteInPlace {gogh.sh,installs/*.sh} \
> +      --replace-fail 'bash ' '${lib.getExe' bashNonInteractive "bash"} '

```suggestion
      --replace-fail 'bash ' '${lib.getExe bashNonInteractive} '
```
