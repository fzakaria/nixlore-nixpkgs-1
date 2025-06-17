From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Tue, 17 Jun 2025 06:31:33 +0000
Message-ID: <416030.c2979109632@nixpkgs.nixlore.dev>
In-Reply-To: <416030@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#issuecomment-2979109632
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check its functionality again? I can't get it to work by `source ./result/etc/bash_completion.d/pinyin_completion.bash`, presumably because of ble.sh

https://github.com/NixOS/nixpkgs/blob/da2bef2f491e4b763ab297e0269ab3fe496fd9a5/nixos/modules/programs/bash/bash-completion.nix#L13
https://github.com/NixOS/nixpkgs/blob/da2bef2f491e4b763ab297e0269ab3fe496fd9a5/nixos/modules/programs/bash/bash-completion.nix#L36

You may need to do like this in bash:
```
# We need to enable bash-completion first
. ${pkgs.bash-completion}/etc/profile.d/bash_completion.sh
. ${pkgs.bash-completion}/etc/bash_completion.d/000_bash_completion_compat.bash

. ${pkgs.bash-pinyin-completion-rs}/etc/bash_completion.d/pinyin_completion.bash
```
