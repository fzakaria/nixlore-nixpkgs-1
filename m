From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 17:50:41 +0000
Message-ID: <331491.rc1700580672@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700580672
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    # expects the template-file at .../templates/3.2.3.stable/linux_x11_64_release
> +    # with 3.2.3 being the version of godot.
> +    mkdir -p $HOME/.local/share/godot
> +    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
> +
> +    runHook postBuild
> +  '';
> +

We also don't need this as well. We're only linking the export templates, but we're not exporting anything.

```suggestion
```
