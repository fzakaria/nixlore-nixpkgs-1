From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Thu, 22 May 2025 14:25:22 +0000
Message-ID: <350460.rc2102704587@nixpkgs.nixlore.dev>
In-Reply-To: <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev> <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460#discussion_r2102704587
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
> @@ -0,0 +1,63 @@
> [...]
> +      inherit rev sha256;
> +    };
> +
> +    patches = [
> +      # Unfortunately some READMEs in data are symlinks to doc which is not included
> +      # resulting in dangling symlinks breaking build
> +      ./delete-dangling-readme.patch
> +    ];

It would probably be simpler to get rid of the patch file, and just do something like

```suggestion
    postInstall = ''
      # Unfortunately some READMEs in data are symlinks to doc which is not included
      # resulting in dangling symlinks breaking build
      rm $out/share/cataclysm-bn/json/{external_tileset/README.md,mapgen/lab/README.md}
    '';
```

(I'm not sure if this is the exact path, but this is the idea)
