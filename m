From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Sat, 11 May 2024 21:19:46 +0000
Message-ID: <310914.c2106033762@nixpkgs.nixlore.dev>
In-Reply-To: <310914@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#issuecomment-2106033762
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi!
> 
> Thanks for your first contribution. Technically, it looks good. However, is it really necessary to update to 0.2.22c? Can't we just wait for the next version?

Hi @drupol thanks for the quick reply -- and for maintaining this package!

I believe I failed to provide a better - more concise - context on why I opened this PR:
- The current package is failing to install LM Studio (please see full log below)
- I also noticed LM Studio devs also changed the download URL

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05pre623656.f1010e0469db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ nix-shell -p lmstudio
these 5 derivations will be built:
  /nix/store/n394c0bgqizy2xgjxlmi7nainj7mvqqd-LM_Studio-0.2.22.AppImage.drv
  /nix/store/jv7k3czv5c7y47cvb2irj6wjhy81l240-lmstudio-0.2.22-extracted.drv
  /nix/store/dqdly8xpyikns094p4xic7lhhpblagh9-lmstudio-0.2.22-init.drv
  /nix/store/91dhzjwgh62k82fr72vpk60yjr2iygvr-lmstudio-0.2.22-bwrap.drv
  /nix/store/s35za31rmv18xswbmhxbraw5bbwrww1n-lmstudio-0.2.22.drv
building '/nix/store/n394c0bgqizy2xgjxlmi7nainj7mvqqd-LM_Studio-0.2.22.AppImage.drv'...

trying https://releases.lmstudio.ai/linux/0.2.22/beta/LM_Studio-0.2.22.AppImage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  545M  100  545M    0     0  3968k      0  0:02:20  0:02:20 --:--:-- 4356k
error: hash mismatch in fixed-output derivation '/nix/store/n394c0bgqizy2xgjxlmi7nainj7mvqqd-LM_Studio-0.2.22.AppImage.drv':
         specified: sha256-hcV8wDhulFAxHDBDKicpEGovwcsn9RaIi/idUz+YzD8=
            got:    sha256-HoAVUU5Z5ueGMSybhT0OKV611v1yU5am0wy0GsCUmvk=
error: 1 dependencies of derivation '/nix/store/jv7k3czv5c7y47cvb2irj6wjhy81l240-lmstudio-0.2.22-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s35za31rmv18xswbmhxbraw5bbwrww1n-lmstudio-0.2.22.drv' failed to build
```
