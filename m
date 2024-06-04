From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.brightness-control-using-ddcutil: fix for ddcutil path patch
Date: Tue, 04 Jun 2024 12:24:04 +0000
Message-ID: <308278.rc1625910033@nixpkgs.nixlore.dev>
In-Reply-To: <308278.patch.86d3f6b9a3c9@nixpkgs.nixlore.dev>
References: <308278@nixpkgs.nixlore.dev> <308278.patch.86d3f6b9a3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308278#discussion_r1625910033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -57,7 +57,11 @@ super: lib.trivial.pipe super [
>      # Has a hard-coded path to a run-time dependency
>      # https://github.com/NixOS/nixpkgs/issues/136111
>      postPatch = ''
> -      substituteInPlace "extension.js" --replace "/usr/bin/ddcutil" "${ddcutil}/bin/ddcutil"
> +      substituteInPlace "schemas/org.gnome.shell.extensions.display-brightness-ddcutil.gschema.xml" --replace-fail "/usr/bin/ddcutil" ${lib.getExe ddcutil}

```suggestion
      substituteInPlace "schemas/org.gnome.shell.extensions.display-brightness-ddcutil.gschema.xml" \
        --replace-fail "/usr/bin/ddcutil" ${lib.getExe ddcutil}
```
