From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: refactor
Date: Thu, 16 Nov 2023 21:51:59 +0000
Message-ID: <267555.rc1396394222@nixpkgs.nixlore.dev>
In-Reply-To: <267555.patch.198106a3d78c@nixpkgs.nixlore.dev>
References: <267555@nixpkgs.nixlore.dev> <267555.patch.198106a3d78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267555#discussion_r1396394222
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -1,45 +1,63 @@
> [...]
> +        "$out"
> +      ] [
> +        (map (p: ''-path "${p}"''))
> +        (builtins.concatStringsSep " -o ")
> +      ];
> +    in ''
> +      find $out -type d ! \( ${pathsToKeep} \) -printf "rm -r \"%p\" 2>/dev/null || true\n" | sh
> +    '';

```suggestion
    postBuild = ''
      shopt -s extglob
      rm -rf $out/!(share)
      rm -rf $out/share/!(wordlists)
      shopt -u extglob
    '';
```
