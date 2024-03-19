From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Tue, 19 Mar 2024 14:37:59 +0000
Message-ID: <295600.rc1530506885@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1527201502@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1527201502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1530506885
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "protonmail-bridge-gui";
> +
> +  inherit (protonmail-bridge) version src;
> +
> +  patches = [
> +    ./use-nix-googletest.patch
> +    ./designator-order-fix.patch
> +  ];

Thanks @jtojnar I think, as the message indicated, I just needed to build it first

```
[daniel@laptop:~/Source/nixpkgs]$ nix run github:jtojnar/nixpkgs-hammering protonmail-bridge-gui
warning: unknown experimental feature 'configurable-impure-env'
warning: unknown experimental feature 'configurable-impure-env'
warning: unknown experimental feature 'configurable-impure-env'
When evaluating attribute ‘protonmail-bridge-gui’:
warning: attribute-ordering
The lists of dependencies, including the attribute “nativeBuildInputs” should preferably come before build system configuration flags’ “cmakeFlags” attribute in the expression.

Near /home/daniel/Source/nixpkgs/pkgs/by-name/pr/protonmail-bridge-gui/package.nix:21:3:
   |
21 |   cmakeFlags = [
   |   ^
Near /home/daniel/Source/nixpkgs/pkgs/by-name/pr/protonmail-bridge-gui/package.nix:31:3:
   |
31 |   nativeBuildInputs = [
   |   ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
warning: attribute-ordering
The attribute “patches” should preferably come before lists of dependencies’ “buildInputs” attribute in the expression.

Near /home/daniel/Source/nixpkgs/pkgs/by-name/pr/protonmail-bridge-gui/package.nix:42:3:
   |
42 |   buildInputs = [
   |   ^
Near /home/daniel/Source/nixpkgs/pkgs/by-name/pr/protonmail-bridge-gui/package.nix:53:3:
   |
53 |   patches = [
   |   ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
warning: explicit-phases
It is a good idea to avoid overriding `installPhase` when possible.

Near /home/daniel/Source/nixpkgs/pkgs/by-name/pr/protonmail-bridge-gui/package.nix:69:3:
   |
69 |   installPhase = ''
   |   ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/explicit-phases.md
```
