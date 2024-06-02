From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NeoVim: LazyVim plugin in :checkhealth, but not loaded
Date: Sun, 02 Jun 2024 20:31:56 +0000
Message-ID: <316733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316733
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
LazyVim plugin is listed in health check, but does not load.

### Steps To Reproduce

1. System-wide configuration.nix
```nix
programs.neovim.enable = true;
programs.neovim.viAlias = true;
programs.neovim.configure = {
  packages.myVimPackage = with pkgs.vimPlugins; {
    # loaded on launch
    start = [
      vim-nix
      zig-vim
      julia-vim
      vim-toml
      fzf-vim
      LazyVim
    ];
    # manually loadable by calling `:packadd $plugin-name`
    opt = [ ];
  };
  customRC = ''
    let mapleader = "\<Space>"
    highlight ExtraWhitespace ctermbg=red guibg=red
    match ExtraWhitespace /\s\+$/
    inoremap jk <ESC>
    inoremap kj <ESC>
    set clipboard=unnamed

    nnoremap <silent> <C-f> :Files<CR>
    nnoremap <silent> <Leader>f :Rg<CR>
    command! -bang -nargs=* Rg call fzf#vim#grep("rg --column --line-number --no-heading --color=always --smart-case ".shellescape(<q-args>), 1, fzf#vim#with_preview({'options': '--delimiter : --nth 4..'}), <bang>0)
    set grepprg=rg\ --vimgrep\ --smart-case\ --follow
    nnoremap <silent> <Leader>rg :Rg <C-R><C-W><CR>
  '';
};
```
2. Run `vi`
3. Try to run `:LazyHealth`

### Expected behavior
LazyVim is loaded

### Screenshots

### Additional context (1/2)

`:checkhealth`

shows
```
lazyvim: require("lazyvim.health").check()

LazyVim ~
- OK Using Neovim >= 0.9.0
- OK `git` is installed
- OK `rg` is installed
- OK `fd` is installed
- OK `lazygit` is installed
```
but `:set rtp` does not show anything lazy*
```
runtimepath=/nix/store/rnmzzcnmp5kv0wmj47vf8pmcg54s2zwm-vim-pack-dir,/nix/store/rnmzzcnmp5kv0wmj47vf8pmcg54s2zwm-vim-pack-dir/pack/*/start/*,~/.config/nvim,/nix/store/4rm9z4755vd17vj1yacn7dqhd526jjr9-konsole-23.08.5/etc/xdg/nvim,/nix/store/s30h0405a9
2qrl3dj6v6h1khh7858vlc-kio-5.113.0/etc/xdg/nvim,/nix/store/plpclwgmvfcwspk461ax6c8r85pspavl-kservice-5.113.0-bin/etc/xdg/nvim,/nix/store/g9vr0w5x62vw54i1szdxcd5frvb265cg-kxmlgui-5.113.0-bin/etc/xdg/nvim,/nix/store/bj61a12qiydf0368bi42d5bvdid96kxa-plasm
a-workspace-5.27.11/etc/xdg/nvim,/nix/store/4hjwhcx5px682n1ky3g3b127b7asywqq-kdelibs4support-5.113.0/etc/xdg/nvim,/nix/store/sa2mdh4jvgqjip8w7kccm0cw06zhngy9-baloo-5.113.0/etc/xdg/nvim,/nix/store/plpclwgmvfcwspk461ax6c8r85pspavl-kservice-5.113.0-bin/et
c/xdg/nvim,/nix/store/s30h0405a92qrl3dj6v6h1khh7858vlc-kio-5.113.0/etc/xdg/nvim,/nix/store/g9vr0w5x62vw54i1szdxcd5frvb265cg-kxmlgui-5.113.0-bin/etc/xdg/nvim,~/.config/kdedefaults/nvim,/nix/store/bj61a12qiydf0368bi42d5bvdid96kxa-plasma-workspace-5.27.11
/etc/xdg/nvim,/nix/store/4hjwhcx5px682n1ky3g3b127b7asywqq-kdelibs4support-5.113.0/etc/xdg/nvim,/nix/store/sa2mdh4jvgqjip8w7kccm0cw06zhngy9-baloo-5.113.0/etc/xdg/nvim,/nix/store/plpclwgmvfcwspk461ax6c8r85pspavl-kservice-5.113.0-bin/etc/xdg/nvim,/nix/sto
re/s30h0405a92qrl3dj6v6h1khh7858vlc-kio-5.113.0/etc/xdg/nvim,/nix/store/g9vr0w5x62vw54i1szdxcd5frvb265cg-kxmlgui-5.113.0-bin/etc/xdg/nvim,/etc/xdg/nvim,/guix/current/etc/xdg/nvim,~/.guix-home/profile/etc/xdg/nvim,~/.guix-profile/etc/xdg/nvim,~/.nix-pro
file/etc/xdg/nvim,/nix/profile/etc/xdg/nvim,~/.local/state/nix/profile/etc/xdg/nvim,/etc/profiles/per-user/pbz/etc/xdg/nvim,/nix/var/nix/profiles/default/etc/xdg/nvim,/run/current-system/sw/etc/xdg/nvim,~/.local/share/nvim/site,/nix/store/4rm9z4755vd17
vj1yacn7dqhd526jjr9-konsole-23.08.5/share/nvim/site,/nix/store/0scjih8lsjh9pkpfj250bv06w8200dw3-knewstuff-5.113.0/share/nvim/site,/nix/store/frgizpb9p73nxbnk3g063abnkzibv16k-knewstuff-5.113.0-bin/share/nvim/site,/nix/store/m3wr1ca1wsp1rijkg8538i079x4y4
cy5-kpackage-5.113.0/share/nvim/site,/nix/store/vj3lkdk24wadidpa69qsvvcbiijycj9i-kpackage-5.113.0-bin/share/nvim/site,/nix/store/xr23y5dkzz62qzx7hnlnv0h5gcyky2ad-kirigami2-5.113.0/share/nvim/site,/nix/store/3vs1awm03r3rvl160n0wq1i19nydn9qv-kpty-5.113.0
/share/nvim/site,/nix/store/vbwl4sjvzfxyv5hnmp8ymm6ih63l3sxw-kparts-5.113.0/share/nvim/site,/nix/store/4f0mzwdqg0c8w2wg6f2hjs4zi87yi109-kparts-5.113.0-bin/share/nvim/site,/nix/store/6dn8z4m7m749d9yz2sxmcmgd085hhslh-knotifyconfig-5.113.0/share/nvim/site
,/nix/store/lgrwibd9y28l2q06cbxrnakgfnaivnjy-kinit-5.113.0/share/nvim/site,/nix/store/7qphan7sxzhq4asys1c4xl4kmwkbnbrq-kwallet-5.113.0/share/nvim/site,/nix/store/ak0290f4ns0hxhsx6q30y3xjijcshy8d-kwallet-5.113.0-bin/share/nvim/site,/nix/store/ykr6nmxb6c
5lsp1ia7pjs39mzjmx9rlg-knotifications-5.113.0/share/nvim/site,/nix/store/2lkcsiayydldi64g4gcry814jpys2wry-kded-5.113.0/share/nvim/site,/nix/store/rmcaz5g93dyzgv6hmx751js8p1pykldp-solid-5.113.0/share/nvim/site,/nix/store/9x2060p4h83jj742p1m2ydn32j9ln6aj
-kjobwidgets-5.113.0/share/nvim/site,/nix/store/wyyhf1pmbgakzkrw5lc6h995qsnkrlyz-kjobwidgets-5.113.0-bin/share/nvim/site,/nix/store/s30h0405a92qrl3dj6v6h1khh7858vlc-kio-5.113.0/share/nvim/site,/nix/store/kghq84v8c41wzva2rf8r29b12f9z8kyd-knotifications-
5.113.0-bin/share/nvim/site,/nix/store/ampqf67wq8n9b53ik88szi90xprip32f-phonon-4.11.1/share/nvim/site,/nix/store/cpbk53w1c73yhq64n5iig65bkd93k5hj-kbookmarks-5.113.0/share/nvim/site,/nix/store/0x568iwq5v420878dhwzw567d0ffjx62-kxmlgui-5.113.0/share/nvim/
site,/nix/store/z59wz37bf0s6sjj1g22cj6dzqgmy8xzb-ktextwidgets-5.113.0/share/nvim/site,/nix/store/3wbg6mj6l6w3hnljhxwywp3rgl11m0k3-sonnet-5.113.0/share/nvim/site,/nix/store/0k2bbh5p2xm8z3gi22axrbnqsh7vf7j1-kservice-5.113.0/share/nvim/site,/nix/store/plp
clwgmvfcwspk461ax6c8r85pspavl-kservice-5.113.0-bin/share/nvim/site,/nix/store/zb6dqxgpj2m0j7inshdqih87kn158zj6-kdbusaddons-5.113.0/share/nvim/site,/nix/store/pcr59vnapk5lpgn25530phn5hi8pk805-kiconthemes-5.113.0/share/nvim/site,/nix/store/1ajfjlwgbzaa0i
q45y28add9yml3w758-kguiaddons-5.113.0/share/nvim/site,/nix/store/xbjl6cq80l3b
```
### Additional context (2/2)

I might be missing the actual config, e.g. https://github.com/LazyVim/starter, but I also tried to follow its install instructions, but it does not get loaded, maybe because of the `customRC` in configuration.nix? Any hints on configuration would be much appreciated.

### Notify maintainers

@linsui

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.88, NixOS, 23.11 (Tapir), 23.11.6743.576ecd43d3b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316733
