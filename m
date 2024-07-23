From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: fix update-deps.sh to use Nix bash
Date: Tue, 23 Jul 2024 02:43:57 +0000
Message-ID: <329272.rc1687348626@nixpkgs.nixlore.dev>
In-Reply-To: <329272.patch.5c354f19ea79@nixpkgs.nixlore.dev>
References: <329272@nixpkgs.nixlore.dev> <329272.patch.5c354f19ea79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329272#discussion_r1687348626
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -23,12 +23,13 @@ let
>          gradle
>        ];
>  
> -      preBuild = ''
> +      preBuild = args.preBuild or "" + ''
>          # Set project name, otherwise defaults to directory name
>          echo -e '\nrootProject.name = "${pname}"' >> settings.gradle
>        '';

```suggestion
      preBuild = ''
        # Set project name, otherwise defaults to directory name
        echo -e '\nrootProject.name = "${pname}"' >> settings.gradle
        ${args.preBuild or ""}
      '';
```

for example, if the `preBuild` needs to undo the `rootProject.name` changes, it's better to have user-defined `preBuild` after the default `preBuild`
