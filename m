From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish standard functions do not end up in the nixos system store path
Date: Wed, 10 Apr 2024 22:57:50 +0000
Message-ID: <303208.c2048567445@nixpkgs.nixlore.dev>
In-Reply-To: <303208@nixpkgs.nixlore.dev>
References: <303208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303208#issuecomment-2048567445
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The store paths to share are in `fish_complete_path` and `fish_function_path`.

```
root@nixos ~# readlink -f $(which fish)
/nix/store/8x24n8synkrl0jb5nsrh01fhzqwk1npa-fish-3.7.0/bin/fish
root@nixos ~# echo $fish_function_path | grep /nix/store/8x24n8synkrl0jb5nsrh01fhzqwk1npa-fish-3.7.0/
/root/.config/fish/functions /nix/store/8x24n8synkrl0jb5nsrh01fhzqwk1npa-fish-3.7.0/etc/fish/functions /root/.local/share/fish/vendor_functions.d /nix/store/8cpsc8d75ps27d6gzcdrdysipddkvpfb-desktops/share/fish/vendor_functions.d /root/.nix-profile/share/fish/vendor_functions.d /nix/profile/share/fish/vendor_functions.d /root/.local/state/nix/profile/share/fish/vendor_functions.d /etc/profiles/per-user/root/share/fish/vendor_functions.d /nix/var/nix/profiles/default/share/fish/vendor_functions.d /run/current-system/sw/share/fish/vendor_functions.d /root/.nix-profile/etc/fish/functions /nix/profile/etc/fish/functions /root/.local/state/nix/profile/etc/fish/functions /etc/profiles/per-user/root/etc/fish/functions /nix/var/nix/profiles/default/etc/fish/functions /run/current-system/sw/etc/fish/functions /root/.nix-profile/share/fish/vendor_functions.d /nix/profile/share/fish/vendor_functions.d /root/.local/state/nix/profile/share/fish/vendor_functions.d /etc/profiles/per-user/root/share/fish/vendor_functions.d /nix/var/nix/profiles/default/share/fish/vendor_functions.d /run/current-system/sw/share/fish/vendor_functions.d /nix/store/8x24n8synkrl0jb5nsrh01fhzqwk1npa-fish-3.7.0/share/fish/vendor_functions.d /nix/store/8x24n8synkrl0jb5nsrh01fhzqwk1npa-fish-3.7.0/share/fish/functions
```
