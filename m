From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sat, 30 Nov 2024 06:54:32 +0000
Message-ID: <357229.rc1864129060@nixpkgs.nixlore.dev>
In-Reply-To: <357229.rc1864102195@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.rc1864102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1864129060
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/kanboard.nix b/nixos/tests/web-apps/kanboard.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  {
> +    name = "kanboard";
> +    meta.maintainers = with pkgs.lib.maintainers; [ yzx9 ];
> +
> +    nodes = {
> +      machine =
> +        { ... }:

If this is omitted, the following error will occur, so it may be required:

```
error: function 'machine' called with unexpected argument 'config'
at /home/yzx9/git/nixpkgs/nixos/tests/web-apps/kanboard.nix:10:9:
     9|       machine =
    10|         { }:
      |         ^
    11|
```
