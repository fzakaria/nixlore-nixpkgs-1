From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Fri, 30 May 2025 08:43:30 +0000
Message-ID: <405944.rc2115421675@nixpkgs.nixlore.dev>
In-Reply-To: <405944@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#discussion_r2115421675
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4760,6 +4760,8 @@ with pkgs;
>  
>    td = callPackage ../tools/misc/td { };
>  
> +  tde2e = callPackage ../by-name/td/tdlib/package.nix { tde2eOnly = true; };

AFAIK, currently the recommended way to do this is to create a "package" in `pkgs/by-name` with `.override { ... }` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#manual-migration-guidelines)

i.e.

`pkgs/by-name/td/tde2e/package.nix`:
```nix
{
  tdlib,
}:

tdlib.override {
  tde2eOnly = true;
}
```

Also, I think it's better to make this change in a tdlib update commit or even in a separate commit (along with adding `tde2eOnly` mode)

OR EVEN, is this alias really needed? Why not just add `(tdlib.override { tde2eOnly = true; })` to `telegram-desktop` dependencies with a comment explaining it?
