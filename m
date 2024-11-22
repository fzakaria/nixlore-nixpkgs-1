From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Fri, 22 Nov 2024 13:29:55 +0000
Message-ID: <328890.c2493773900@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2493773900
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie: It's still on my todo-list to investigate `security.wrappers` a bit more and open an issue/discussion to see whether that is possible, just didn't get around to it yet… but in any case I also think that such a more general fix will take time, so for now I think it would be good to implement a workaround like this one.

Some thoughts/questions we should probably still discuss (even though they are not necessarily part of this PR):
* Do you think the current interface (automatic override of `pkgs.espanso-wayland` if the user sets `programs.espanso.capdacoverride.enable = true`) is fine? Let me know if I should change anything.

* `pkgs.espanso-wayland` is basically broken without this. So I guess we should at least reference the requirement to set `programs.espanso.capdacoverride.enable = true` in the documentation for `pkgs.espanso-wayland` and possibly in the documentation for the NixOS module `services.espanso` as well as in the documentation for the Home Manager (HM) module `services.espanso`.

  One might also think about whether to do one of the following:
  * Automatically set `programs.espanso.capdacoverride.enable = true` if the user tries to set `services.espanso.package` to a Wayland package. This won't be possible from the HM module.
  * Assert that `programs.espanso.capdacoverride.enable = true` if the user tries to set `services.espanso.package` to a Wayland package. This should probably be also possible from the HM Module, but only if it is not a standalone HM installation (for which `pkgs.espanso-wayland` wouldn't work in any case).

* Since this change defines the new `espanso-wayland` package at evaluation time (because it depends on the option `security.wrapperDir`), installing `pkgs.espanso-wayland` with this will always result in a local rebuild (not using the binary cache). In almost all cases, `security.wrapperDir` will be `"/run/wrappers/bin"` (in particular, since [it is an internal variable](https://github.com/NixOS/nixpkgs/blob/057f63b6dc1a2c67301286152eb5af20747a9cb4/nixos/modules/security/wrappers/default.nix#L225) which is only there [for NixOS developers](https://github.com/NixOS/nixpkgs/blob/c83af730d63ecb132cbbb4f90e8b84ca8877b014/lib/options.nix#L82-L83)). It might make sense to add a "hidden" derivation like `pkgs._espanso-wayland` with the default value of `security.wrapperDir` hardcoded. That way, it should end up in the binary cache (~~I **think** I have seen packages doing something like this for the same reasons, but not sure~~; `pkgs.singularity` seems to define `pkgs.singularity-overriden-nixos` solely because of the binary cache, see [here](https://github.com/NixOS/nixpkgs/blob/323b64d759c55cfd8fb044a1df125d39b1a8065b/pkgs/top-level/all-packages.nix#L14404-L14409), [here](https://github.com/NixOS/nixpkgs/blob/323b64d759c55cfd8fb044a1df125d39b1a8065b/pkgs/applications/virtualization/singularity/packages.nix#L101-L107), and [here](https://github.com/NixOS/nixpkgs/blob/323b64d759c55cfd8fb044a1df125d39b1a8065b/pkgs/applications/virtualization/singularity/packages.nix#L114-L115)).
