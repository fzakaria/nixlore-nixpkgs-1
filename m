From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-chrome: 127.0.6533.72 -> 127.0.6533.88
Date: Wed, 31 Jul 2024 19:21:16 +0000
Message-ID: <331348.rc1698996326@nixpkgs.nixlore.dev>
In-Reply-To: <331348.patch.3df37db21c9b@nixpkgs.nixlore.dev>
References: <331348@nixpkgs.nixlore.dev> <331348.patch.3df37db21c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331348#discussion_r1698996326
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -1,83 +1,185 @@
> [...]
>    buildInputs = [
> -    # needed for GSETTINGS_SCHEMAS_PATH
> -    gsettings-desktop-schemas glib gtk3
> -
>      # needed for XDG_ICON_DIRS
>      adwaita-icon-theme
> +    glib
> +    gtk3

I was wondering why gtk4 is in `deps` but missing from `buildInputs`, adding this won't hurt.

```suggestion
    gtk3
    gtk4
```
