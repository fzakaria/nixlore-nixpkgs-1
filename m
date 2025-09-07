From: "infinitisno" <infinitisno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linuxKernels.packages.linux_bore
Date: Sun, 07 Sep 2025 18:17:24 +0000
Message-ID: <324859.c3263952213@nixpkgs.nixlore.dev>
In-Reply-To: <324859@nixpkgs.nixlore.dev>
References: <324859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324859#issuecomment-3263952213
X-GitHub-Login: infinitisno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bore scheduler can be enabled via `boot.kernelPatches`.

Example:
Add following input to flake.nix:
```nix
{
  inputs = {
    bore-scheduler-src = {
      url = "github:firelzrd/bore-scheduler";
      flake = false;
    };
  };
}
```
And add following to system configuration:
```nix
      boot.kernelPackages = pkgs.linuxPackages_latest;
      boot.kernelPatches = let
        patchesDir = "${inputs.bore-scheduler-src}/patches/testing/linux-${lib.versions.majorMinor config.boot.kernelPackages.kernel.version}-bore";
      in
        lib.mapAttrsToList (name: _: {
          name = "bore-${name}";
          patch = "${patchesDir}/${name}";
        }) (builtins.readDir patchesDir);
```
