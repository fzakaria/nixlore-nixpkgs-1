From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: move to package by name
Date: Fri, 16 Aug 2024 20:47:13 +0000
Message-ID: <334396.rc1720332861@nixpkgs.nixlore.dev>
In-Reply-To: <334396.rc1715414168@nixpkgs.nixlore.dev>
References: <334396@nixpkgs.nixlore.dev> <334396.rc1715414168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334396#discussion_r1720332861
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26878,8 +26878,7 @@ with pkgs;
>  
>    ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
>  
> -  open-vm-tools = callPackage ../applications/virtualization/open-vm-tools { };
> -  open-vm-tools-headless = open-vm-tools.override { withX = false; };

Let me explain.

Most of time a package in all-packages is declared as you have seen above:

```nix
package = callPackage path/to/package/default.nix { };
```

Moving it to by-name is straightforward: just move the file and delete the reference in all-packages.
A special procedure will "reinsert" the code below:

```nix
package = callPackage ../by-name/pa/package/package.nix { };
```

Sometimes there are  packages with multiple options:

```nix
{ lib, 
  stdenv,
  engine ? "SDL", # possible values: SDL X11 CURSES 
}:
```

Per convenience, we create aliases at all-packages.nix:

```nix
package = callPackage path/to/package/default.nix { };
packageSDL = package.overrides { engine = "SDL"; };
packageX11 = package.overrides { engine = "X11"; };
```

In the case above, you need to deal only with the migration of the first expression, since the two others below are mere references. Conceptually you would end with something like

```nix
package = callPackage ../by-name/pa/package/package.nix { };
packageSDL = package.overrides { engine = "SDL"; };
packageX11 = package.overrides { engine = "X11"; };
```

But the first line can be deleted since it will be added implicitly:

```nix
packageSDL = package.overrides { engine = "SDL"; };
packageX11 = package.overrides { engine = "X11"; };
```
