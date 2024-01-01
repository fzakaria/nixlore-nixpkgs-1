From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: 3.1.3 -> 3.2.1, cleaner packaging
Date: Mon, 01 Jan 2024 21:23:51 +0000
Message-ID: <278137.rc1439086408@nixpkgs.nixlore.dev>
In-Reply-To: <278137.patch.bc809761f5d0@nixpkgs.nixlore.dev>
References: <278137@nixpkgs.nixlore.dev> <278137.patch.bc809761f5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278137#discussion_r1439086408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
> @@ -4,31 +4,28 @@
> [...]
> -      --replace 'Icon=launcher' 'Icon=lunar-client'
> -  '';
> +  extraInstallCommands =
> +    let contents = appimageTools.extract { inherit pname version src; };
> +    in ''
> +      mv $out/bin/{${pname}-*,${pname}}
> +      source "${makeWrapper}/nix-support/setup-hook"
> +      wrapProgram $out/bin/${pname} \

```suggestion
      mv $out/bin/{lunar-client-*,lunar-client}
      source "${makeWrapper}/nix-support/setup-hook"
      wrapProgram $out/bin/lunar-client \
```
pname does not need to be overused like this
