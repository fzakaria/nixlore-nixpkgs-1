From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Wed, 19 Mar 2025 15:25:26 +0000
Message-ID: <388902.rc2003625753@nixpkgs.nixlore.dev>
In-Reply-To: <388902.r2698937495@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.r2698937495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2003625753
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
> @@ -98,14 +106,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    rm -rf $out/libexec/gnome-session-ctl
> -  '';
> +      # Our provided one is being used
> +      rm -rf $out/libexec/gnome-session-ctl
> +    ''
> +    + lib.optionalString x11Support ''
> +      moveToOutput share/xsessions "$sessions"
> +    '';

We can minimize the formatting changes by interpolating the optional string:

```nix
postInstall = ''
  mkdir $sessions
  moveToOutput share/wayland-sessions "$sessions"
  # Our provided one is being used
  rm -rf $out/libexec/gnome-session-ctl

  ${lib.optionalString x11Support ''
    moveToOutput share/xsessions "$sessions"
  ''}
'';
```
