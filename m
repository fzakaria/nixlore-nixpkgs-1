From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catppuccin-plymouth: unstable-2022-12-10 -> 0-unstable-2024-05-28
Date: Fri, 31 May 2024 21:24:02 +0000
Message-ID: <315826.rc1622961914@nixpkgs.nixlore.dev>
In-Reply-To: <315826.patch.895a9ca48cea@nixpkgs.nixlore.dev>
References: <315826@nixpkgs.nixlore.dev> <315826.patch.895a9ca48cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315826#discussion_r1622961914
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      sed -i 's:\(^ImageDir=\)/usr:\1'"$out"':' catppuccin-${variant}.plymouth
> +      mkdir -p $out/share/plymouth/themes/catppuccin-${variant}
> +      cp * $out/share/plymouth/themes/catppuccin-${variant}
> +
> +      runHook postInstall
> +    '';
> +
> +    passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };

The script can infer on its own that it needs to use `0` if no previous tags exist. There's a hint in the script's comments about this being necessary, but that's bitrotten & doesn't apply for tag-less repos anymore. This shouldn't be necessary.

```suggestion
    passthru.updateScript = unstableGitUpdater { };
```

Fix of the documentation bitrot: https://github.com/NixOS/nixpkgs/pull/316264
