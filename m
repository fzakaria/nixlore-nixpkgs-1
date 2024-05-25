From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-startuptime: init at 1.3.2
Date: Sat, 25 May 2024 18:04:42 +0000
Message-ID: <314504.rc1614793531@nixpkgs.nixlore.dev>
In-Reply-To: <314504.patch.acaf6830048f@nixpkgs.nixlore.dev>
References: <314504@nixpkgs.nixlore.dev> <314504.patch.acaf6830048f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314504#discussion_r1614793531
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vim-startuptime/package.nix b/pkgs/by-name/vi/vim-startuptime/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  pname = "vim-startuptime";
> +  version = "1.3.2";

```suggestion
let
  pname = "vim-startuptime";
  version = "1.3.2";
in
buildGoModule {
  inherit pname version;
  ldflags = [
    "-s"
    "-w"
  ];
```
Using `rec` is discourage, please take a look at: <https://nix.dev/guides/best-practices#recursive-attribute-set-rec>
