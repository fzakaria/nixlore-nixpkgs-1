From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: add fhs wrapper to run downloaded binaries
Date: Sat, 27 Apr 2024 02:11:16 +0000
Message-ID: <304039.rc1581712252@nixpkgs.nixlore.dev>
In-Reply-To: <304039.patch.aca15021d66f@nixpkgs.nixlore.dev>
References: <304039@nixpkgs.nixlore.dev> <304039.patch.aca15021d66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304039#discussion_r1581712252
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
> @@ -16,84 +16,111 @@
> [...]
> +    runScript = "${unwrapped}/bin/.firefoxpwa-wrapped";
> +    targetPkgs = pkgs: [
> +      pkgs.dbus-glib
> +      pkgs.gtk3
> +      pkgs.alsaLib
> +      pkgs.xorg.libXtst
> +      pkgs.xorg.libX11
> +    ];

Perhaps use firefox-unwrapped's buildInputs?

```suggestion
    targetPkgs = _: firefox-unwrapped.buildInputs;
```
