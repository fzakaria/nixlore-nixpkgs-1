From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Mon, 16 Sep 2024 11:57:25 +0000
Message-ID: <342188.rc1761011450@nixpkgs.nixlore.dev>
In-Reply-To: <342188.rc1760956594@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev> <342188.rc1760956594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#discussion_r1761011450
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bochs/options.nix b/pkgs/by-name/bo/bochs/options.nix
> @@ -0,0 +1,17 @@
> [...]
> +  stdenv,
> +  ...
> +}:
> +
> +{
> +  options = {
> +    interfaces = lib.mkOption {
> +      default = [ "SDL2" "term" "wx" "x11" ];

> a bunch of individual options

Like the previous commit?
https://github.com/NixOS/nixpkgs/pull/342188/commits/0e3afc49b1f4a4bb24235fa3f3c14d7b905b3005

> a freeform attrset

Like this?

```nix
options = {
  interfaces = lib.mkOption {
    default = {
      sdl =  true;
      term =  true;
      # . . .
    };
  };
};
```
