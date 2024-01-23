From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Tue, 23 Jan 2024 16:33:25 +0000
Message-ID: <271483.c1906453334@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1906453334
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's an alternative method which fixes all Source 1 games without modifying launch options.
> 
>     * Pros: Doesn't pollute system libraries, No LD_PRELOAD, Same solution on all Linux platforms
> 
>     * Cons: Might break other Linux native games if they don't like gperftools?
> 
> 
> ```
> (steam.override { extraLibraries = pkgs: [ pkgs.gperftools ]; })
> ```
> 
> Mostly unrelated, but I actually do quite a few whacky things with Steam's package in `home-manager` so I'll share below what my _actual_ steam package declaration looks like:
> 
> ```
> # This creates a wrapper forcing the binary to always run through nixGL, enabling hardware accel outside NixOS
> # Not necessary on nixOS. Needs tweaking to work with NVIDIA, details here: https://github.com/nix-community/nixGL
> let
>   nixVulkan = nixgl.packages.${pkgs.system}.nixVulkanIntel; # nixgl refers to the nixGL flake (see above link)
>   nixVulkanWrap = pkg: lib.meta.hiPrio (pkgs.symlinkJoin {
>     name = pkg.name;
>     paths = [
>       (pkgs.writeShellApplication {
>         name = pkg.meta.mainProgram;
>         runtimeInputs = [ nixVulkan ];
>         text = ''exec ${lib.getExe nixVulkan} ${lib.getExe pkg} "$@"'';
>       })
>       pkg
>     ];
>   });
> # The above wrapper is overkill for just Steam, but in my full config I use it with lots of packages
> in (nixVulkanWrap (steam.override {
>   # Fixes Source 1 games like TF2, unlikely chance of breaking other Linux native games though?
>   extraLibraries = pkgs: [ pkgs.gperftools ]; 
>   # Here we do some linker tricks to achieve two different goals:
>   # - Automatically enable gamemode whenever Steam is running
>   # -- NOTE: Assumes that a working system install of gamemode already exists!
>   # - Fix invisible Steam Input cursors on Wayland using extest
>   # -- extest is not yet on nixpkgs, but will be soon (see https://github.com/NixOS/nixpkgs/pull/269881)
>   # -- For the time being I've been using my own flake to overlay it in: https://github.com/chaorace/extest-nix
>   extraProfile = let gmLib = "${lib.getLib(pkgs.gamemode)}/lib"; in ''
>     export LD_PRELOAD="${pkgs.extest}/lib/libextest.so:${gmLib}/libgamemodeauto.so:$LD_PRELOAD"
>     export LD_LIBRARY_PATH="${gmLib}:$LD_LIBRARY_PATH"
>   '';
> }))
> ```

@chaorace 
You don't need libgamemodeauto unless you want to use it for all games? 
https://github.com/FeralInteractive/gamemode/issues/345
