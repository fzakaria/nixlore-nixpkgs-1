From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyi: init at 1.0.4
Date: Wed, 07 Aug 2024 10:06:56 +0000
Message-ID: <332964.rc1706742665@nixpkgs.nixlore.dev>
In-Reply-To: <332964.patch.b83ad8ea1e52@nixpkgs.nixlore.dev>
References: <332964@nixpkgs.nixlore.dev> <332964.patch.b83ad8ea1e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332964#discussion_r1706742665
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyi/package.nix b/pkgs/by-name/fy/fyi/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    changelog = "https://codeberg.org/dnkl/fyi/releases/tag/${finalAttrs.version}";
> +    description = "Command line utility to create desktop notifications";
> +    homepage = "https://codeberg.org/dnkl/fyi";
> +    license = [ licenses.mit ];
> +    mainProgram = "fyi";
> +    maintainers = [ "marnym" ];
> +    platforms = with platforms; linux;
> +  };

```suggestion
  meta = {
    changelog = "https://codeberg.org/dnkl/fyi/releases/tag/${finalAttrs.version}";
    description = "Command line utility to create desktop notifications";
    homepage = "https://codeberg.org/dnkl/fyi";
    license = [ lib.licenses.mit ];
    mainProgram = "fyi";
    maintainers = with lib.maintainers; [ marnym ];
    platforms = lib.platforms.linux;
  };
```
Note the maintainers line. Instead of a list of string, it takes in a list of attribute sets. Add your information to `maintainers/maintainer-list.nix`, like this: https://github.com/NixOS/nixpkgs/pull/332936/commits/345030401cf8ae6c3ab181eeddfdd44aca66685a
Your entry into the `maintainer-list.nix` file should be alphabetically sorted, and separated into its own commit, named `maintainers: add marnym`.
