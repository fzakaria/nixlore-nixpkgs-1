From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.7.2.1 -> 1.8.0
Date: Sat, 02 Nov 2024 14:47:20 +0000
Message-ID: <351291.rc1826582155@nixpkgs.nixlore.dev>
In-Reply-To: <351291.patch.5ebc7e350b92@nixpkgs.nixlore.dev>
References: <351291@nixpkgs.nixlore.dev> <351291.patch.5ebc7e350b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351291#discussion_r1826582155
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>      # https://github.com/89luca89/distrobox/issues/408
>      substituteInPlace ./distrobox-generate-entry \
> -      --replace-fail 'icon_default="''${HOME}/.local' "icon_default=\"$out"
> +      --replace-fail 'icon_default="''${XDG_DATA_HOME:-''${HOME}/.local' 'icon_default="''${XDG_DATA_HOME:-''$out'

The literal result of this is:

```bash
icon_default="${XDG_DATA_HOME:-$out/share}/icons/terminal-distrobox-icon.svg"
```

In general, I don't really think we want to inject a Nix store path here. Why don't we just patch this to use the icon name (equivalent to having `Icon=terminal-distrobox-icon` in the final desktop entry)
