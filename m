From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Sun, 12 May 2024 05:08:53 +0000
Message-ID: <310914.c2106120852@nixpkgs.nixlore.dev>
In-Reply-To: <310914@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#issuecomment-2106120852
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ```
> $ nix-shell -p lmstudio
> these 5 derivations will be built:
>   /nix/store/n394c0bgqizy2xgjxlmi7nainj7mvqqd-LM_Studio-0.2.22.AppImage.drv
>   /nix/store/jv7k3czv5c7y47cvb2irj6wjhy81l240-lmstudio-0.2.22-extracted.drv
>   /nix/store/dqdly8xpyikns094p4xic7lhhpblagh9-lmstudio-0.2.22-init.drv
>   /nix/store/91dhzjwgh62k82fr72vpk60yjr2iygvr-lmstudio-0.2.22-bwrap.drv
>   /nix/store/s35za31rmv18xswbmhxbraw5bbwrww1n-lmstudio-0.2.22.drv
> building '/nix/store/n394c0bgqizy2xgjxlmi7nainj7mvqqd-LM_Studio-0.2.22.AppImage.drv'...
> 
> trying https://releases.lmstudio.ai/linux/0.2.22/beta/LM_Studio-0.2.22.AppImage
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100  545M  100  545M    0     0  3968k      0  0:02:20  0:02:20 --:--:-- 4356k
> 
> error: hash mismatch in fixed-output derivation '/nix/store/n394c0bgqizy2xgjxlmi7nainj7mvqqd-LM_Studio-0.2.22.AppImage.drv':
>          specified: sha256-hcV8wDhulFAxHDBDKicpEGovwcsn9RaIi/idUz+YzD8=
>             got:    sha256-HoAVUU5Z5ueGMSybhT0OKV611v1yU5am0wy0GsCUmvk=
> error: 1 dependencies of derivation '/nix/store/jv7k3czv5c7y47cvb2irj6wjhy81l240-lmstudio-0.2.22-extracted.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/s35za31rmv18xswbmhxbraw5bbwrww1n-lmstudio-0.2.22.drv' failed to build
> ```

A hash mismatch? Now that is *very* odd. That means upstream is now delivering a different binary compared to before which is generally a pretty bad sign — if they can just change it willy-nilly, it potentially opens up downstream users for supply chain attacks. Bit hyperbolical, but it could happen.
