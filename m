From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo-control: fix gobject introspection error
Date: Sun, 23 Mar 2025 10:35:06 +0000
Message-ID: <375411.rc2009072712@nixpkgs.nixlore.dev>
In-Reply-To: <375411.patch.2a16a8a27f7a@nixpkgs.nixlore.dev>
References: <375411@nixpkgs.nixlore.dev> <375411.patch.2a16a8a27f7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375411#discussion_r2009072712
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo-control/package.nix b/pkgs/by-name/sw/switcheroo-control/package.nix
> @@ -28,6 +29,7 @@ python3Packages.buildPythonApplication rec {
>      ninja
>      meson
>      pkg-config
> +    wrapGAppsNoGuiHook
>    ];

Please add 

```
  dontWrapGApps = true;

  # Arguments to be passed to `makeWrapper`, only used by buildPython*
  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```

To avoid double wrapping.
