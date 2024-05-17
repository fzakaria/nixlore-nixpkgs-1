From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Fri, 17 May 2024 17:44:38 +0000
Message-ID: <295846.rc1605365792@nixpkgs.nixlore.dev>
In-Reply-To: <295846.patch.ced6734812dd@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev> <295846.patch.ced6734812dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#discussion_r1605365792
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -34,7 +41,40 @@ let
> [...]
> +        (lib.mapAttrsToList (name: value: "ln -s ${value} $out/plugins/${name}") plugins)}
> +    ''}
> +
> +    mkdir $out/flavors
> +    ${lib.optionalString (flavors != { }) ''
> +        ${lib.concatMapStringsSep
> +        "\n"
> +        (lib.mapAttrsToList (name: value: "ln -s ${value} $out/plugins/${name}") flavors)}

```suggestion
        (lib.mapAttrsToList (name: value: "ln -s ${value} $out/flavors/${name}") flavors)}
```
