From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmars: init at 0.9.4
Date: Sun, 10 Nov 2024 13:32:09 +0000
Message-ID: <347177.rc1835696982@nixpkgs.nixlore.dev>
In-Reply-To: <347177.rc1835693259@nixpkgs.nixlore.dev>
References: <347177@nixpkgs.nixlore.dev> <347177.rc1835693259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347177#discussion_r1835696982
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmars/package.nix b/pkgs/by-name/pm/pmars/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchzip,
> +  installShellFiles,
> +  libX11,
> +  ncurses,
> +  pkg-config,
> +  graphxMode ? "${if stdenv.hostPlatform.isLinux then "XWIN" else "CURSES"}GRAPHX",

You mean like

```suggestion
  enableXwinGraphics ? false,
```

…

```nix
let
  graphxMode = "${if enableXwinGraphics then "XWIN" else "CURSES"}GRAPHX";
in
# + other adjustments to look at `enableXwinGraphics` instead of `graphxMode`
```

```nix
pmars-x11 = pmars.override {
  enableXwinGraphics = true;
};
```
?
