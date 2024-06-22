From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: init at 2.24.11.85
Date: Sat, 22 Jun 2024 15:08:57 +0000
Message-ID: <321464.rc1649728534@nixpkgs.nixlore.dev>
In-Reply-To: <321464.rc1649701914@nixpkgs.nixlore.dev>
References: <321464@nixpkgs.nixlore.dev> <321464.rc1649701914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321464#discussion_r1649728534
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=relbranch";
> +    hash = "sha256-vbgym7AfRi6kzZVMPRA6lP+6pL8cXnR7yt9hWPnt3+E=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  sourceRoot = ".";

Yes otherwise:

```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/p6if257110mplhs4rk6f0gm3vgf108f3-WhatsApp.app
source root is WhatsApp.app
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
cp: missing destination file operand after '/nix/store/vchh2i1dz0n6pnl4hyby98ld312ayih2-whatsapp-for-mac-2.24.11.85/Applications'
Try 'cp --help' for more information.
```
