From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 11:36:35 +0000
Message-ID: <403839.rc2134646186@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134566557@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134566557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134646186
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -245,24 +245,22 @@ let
> [...]
> +                specialArgs
> +                ;
> +              _class = class;
> +            }
> +            // specialArgs
> +          );
> +
> +      merged = mergeModules prefix (reverseList collected.modules);

Your setup might be close to a rounding threshold. I would expect the intermediate, reversed list to be released by GC, but I haven't actually analyzed it.
- https://github.com/NixOS/nix/issues/13336

@infinisil and I have inherited this apparently arbitrary quirk, and I don't think we know exactly why this was added, but it's still here for at least two reasons:
- Changing it will have a subtle effect that will change the ordering of lists that have been declared across multiple modules. Users won't know what happened to their stuff.
- A second order effect: diminishing the correlation between the order in files and the order in the evaluated configuration makes users wary of relying on that, which is somewhat good for the overall reusability of modules across the ecosystem.
