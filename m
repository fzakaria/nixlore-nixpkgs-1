From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Mon, 16 Sep 2024 11:14:42 +0000
Message-ID: <342188.rc1760956594@nixpkgs.nixlore.dev>
In-Reply-To: <342188.patch.1842dc2d8015@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev> <342188.patch.1842dc2d8015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#discussion_r1760956594
X-GitHub-Login: Atemu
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

Lists compose quite poorly. A better design could be to make these a bunch of individual options or a freeform attrset such that you can set them like this:

```Nix
{
  sdl2 = true;
  term = true;
  wx = true;
  x11 = true;
  somethinElse = false;
}
```
