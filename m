From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Mon, 17 Mar 2025 11:30:17 +0000
Message-ID: <389585.rc1998537867@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1998537867
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,263 @@
> [...]
> +        }
> +        target_platform = platform_mapping.get(nix_system)
> +        if not target_platform:
> +            print(
> +                f"Warning: Unknown Nix system '{nix_system}'. Cannot determine targetPlatform.",
> +                file=sys.stderr,
> +            )
> +            sys.exit(1)


```suggestion
        try:
            return platform_mapping[nix_system]
        except KeyError:
            print(
                f"Error: Unknown Nix system '{nix_system}'. Cannot determine targetPlatform.",
                file=sys.stderr,
            )
            sys.exit(1)
```
