From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `--enable-wayland-ime` with `--enable-wayland-ime=true` for the arguments to properly work
Date: Thu, 05 Dec 2024 15:46:07 +0000
Message-ID: <361341.c2520676496@nixpkgs.nixlore.dev>
In-Reply-To: <361341@nixpkgs.nixlore.dev>
References: <361341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361341#issuecomment-2520676496
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the patch! Now VSCode can accept path arguments as before.
> 
> However, I feel there might be a better way to address this issue 🥹.
> 
> Specifically, it might be more appropriate to place `--enable-wayland-ime` and other additional arguments for Wayland after `$@` instead of before. This way, we wouldn't need to change it to `--enable-wayland-ime=true`, and it could also prevent future issues where new arguments might accidentally cause problems concatenating with $@.
> 
> To achieve this, we can simply change `--add-flags` to `--append-flags`:
> 
> https://github.com/NixOS/nixpkgs/blob/9c34193fcba3201797da211aae03bbe48789790d/pkgs/build-support/setup-hooks/make-wrapper.sh#L167-L174
> 
> and these flags would be passed to `flagsAfter` when making a wrapper:
> 
> https://github.com/NixOS/nixpkgs/blob/d6c2d483f153e8c6a793e775be5968a6dc45760a/pkgs/build-support/setup-hooks/make-wrapper.sh#L189-L190
> 
> Similarly, the Visual Studio Code package in AUR places `$@` before user-defined flags like `--enable-wayland-ime`:
> 
> https://aur.archlinux.org/cgit/aur.git/tree/visual-studio-code-bin.sh?h=visual-studio-code-bin

As a newbie to Electron and nix, I had no idea that such a solution existed.😇 I would like to leave this to you or others in case yours is the best solution as I have no more energy to open another PR. (Maybe my Python scripts in the description can be utilized.)
