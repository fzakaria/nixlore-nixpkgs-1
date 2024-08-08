From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim-0.10.1/bin/nvim-ruby out of date
Date: Thu, 08 Aug 2024 08:25:22 +0000
Message-ID: <333185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333185
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The NeoVim healthcheck reports that the Ruby provider is out of date:

```
provider.ruby: require("provider.ruby.health").check()

Ruby provider (optional)
- Ruby: ruby 3.1.6p260 (2024-05-29 revision a777087be6) [x86_64-linux]
- Host: /nix/store/wgjiic9sik4vb09cvylbjxnw31drn5m5-neovim-0.10.1/bin/nvim-ruby
- WARNING Gem "neovim" is out-of-date. Installed: 0.9.0
  , latest: neovim (0.10.0, 0.9.1, 0.9.0, 0.8.1, 0.8.0, 0.7.1, 0.7.0, 0.6.2, 0.6.1, 0.6.0, 0.5.1, 0.5.0, 0.4.0, 0.3.3, 0.3.2, 0.3.1, 0.3.0, 0.2.5, 0.2.4, 0.2.3, 0.2.2, 0.2.1, 0.   2.0, 0.1.0, 0.0.6, 0.0.5, 0.0.4, 0.0.3, 0.0.2, 0.0.1)
  
  - ADVICE:
    - Run in shell: gem update neovim
```

### Steps to reproduce

1. Create a minimal NeoVim setup with

   ```nix
   {
     programs.neovim = {
       configure.packages.myVimPackage = {
         start = [ pkgs.vimPlugins.LazyVim ];
       };
       enable = true;
     };
   
     users.users.default.packages = [
       pkgs.fd
       pkgs.lazygit
     ];
   }
   ```
2. Build & run on nixos-unstable
3. Run `nvim`
4. `:checkhealth`

@manveru @rvolosatovs

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11pre662544.cb9a96f23c49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333185
