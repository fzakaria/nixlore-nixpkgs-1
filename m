From: "afifurrohman-id" <afifurrohman-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs/neovim: customRC config didn't apply
Date: Fri, 21 Feb 2025 03:05:42 +0000
Message-ID: <383829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383829
X-GitHub-Login: afifurrohman-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I have follow nix neovim config https://nixos.wiki/wiki/Neovim

and i my config is something like this:
```nix
programs.neovim = {
  enable = true;
  configure = {
    customRC = ''
		set clipboard=unnamedplus
    '';
  };
};
```

but when i check using `:verbose set clipboard?` the result is **empty**

### Steps to reproduce

- add in /etc/nixos/configuration.nix
```nix
programs.neovim = {
  enable = true;
  configure = {
    customRC = ''
		set clipboard=unnamedplus
    '';
  };
};
```

- reload
```sh
sudo nixos-rebuild switch
```

- run nvim in root
```
sudo nvim
``

- check clipboard in nvim
```
`:verbose set clipboard?`
```

### Expected behaviour

it should works, like using home manager

### Screenshots

![Image](https://github.com/user-attachments/assets/85be4341-3bd6-4a25-920e-de61d264a11b)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.78, NixOS, 24.11 (Vicuna), 24.11.714685.36864ed72f23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383829
