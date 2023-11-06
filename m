From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider renaming `environment.variables` to `environment.shellVariables`
Date: Mon, 06 Nov 2023 18:19:24 +0000
Message-ID: <265890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265890
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, `environment.variables` is designed to hook into each shell's configuration:
- `/etc/profile` for [bash](https://github.com/NixOS/nixpkgs/blob/46468d801d2eaadbfabf7be04e59acdde61efb22/nixos/modules/programs/bash/bash.nix#L122)
- `/etc/zshenv` for [zsh](https://github.com/NixOS/nixpkgs/blob/46468d801d2eaadbfabf7be04e59acdde61efb22/nixos/modules/programs/zsh/zsh.nix#L188)
- `/etc/fish/nixos-env-preinit.fish` for [fish](https://github.com/NixOS/nixpkgs/blob/46468d801d2eaadbfabf7be04e59acdde61efb22/nixos/modules/programs/fish.nix#L187)
- ...

The x11 wrapper also sources these variables indirectly through bash's `/etc/profile`: https://github.com/NixOS/nixpkgs/blob/46468d801d2eaadbfabf7be04e59acdde61efb22/nixos/modules/services/x11/display-managers/default.nix#L61

Which only works when other shells are enabled because there's no option to disable bash:

https://github.com/NixOS/nixpkgs/blob/46468d801d2eaadbfabf7be04e59acdde61efb22/nixos/modules/programs/bash/bash.nix#L114

Although, I keep running into scenarios where `environment.variables` doesn't get applied, and I end up resorting to `environment.sessionVariables` instead:
- #109060
- #265886

It seems like `environment.sessionVariables` can always be used in place of `environment.variables` and is more reliable. Is there any reason to keep using `environment.variables`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265890
