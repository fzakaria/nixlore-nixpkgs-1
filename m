From: "willbelr" <willbelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vim: missing dependancies for Black plugin
Date: Mon, 19 Feb 2024 20:47:43 +0000
Message-ID: <290027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290027
X-GitHub-Login: willbelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing Vim plugins via configuration.nix, certain ones like ALE and YouCompleteMe function seamlessly despite requiring complex dependencies for their backend, which is quite wonderful. However, when it comes to installing the Black plugin, although the Python backend is provided, its Vim module is missing. A workaround entails installing the Vundle plugin manager alongside black in configuration.nix, followed by updating the vimrc as demonstrated below, and finally installing the black Vim module with :PluginInstall.

```
call vundle#begin()
Plugin 'psf/black'
call vundle#end()
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the Vim plugins in configuration.nix

```
  environment.systemPackages = with pkgs; [
    (let
      myVim = vim-full.customize {
        name = "vim";
        vimrcConfig.customRC = builtins.readFile ./sources/.vimrc;
        vimrcConfig.packages.myVimPackage = with vimPlugins; {
          start = [
            black
            Vundle-vim
          ];
        };
      };
    in myVim)

   # Add system packages here ...
  ];
```

2. Open `vim` in a terminal
3. Type `:Black`
4. Result: `E492: Not an editor command: Black`

### Expected behavior
Typing `:Black` sould start the formatting tool without further setup

### Additional context
Output of `:echo &rtp` below, showing that the Python backend is properly loaded in the vim runtime paths. `/home/user/.vim/bundle/black/after` is included in the paths but does not exist.
```
/home/user/.vim,/home/user/.vim/bundle/black,/nix/store/3wlnaivc7z1q3zhbz6lw0gnpgs2jdrb2-vim-pack-dir,/nix/store/3wlnaivc7z1q3zhbz6lw0gnpgs2jdrb2-vim-pack-dir/pack/myVimPackage/start/black,/ni
x/store/3wlnaivc7z1q3zhbz6lw0gnpgs2jdrb2-vim-pack-dir/pack/myVimPackage/start/Vundle.vim,/nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vimfiles,/nix/store/nb09vgpi2vv
kc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90,/nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vimfiles/after,/home/user/.vim/after,/home/user/.vim/bundle/blac
k/after
```

Output of `:scriptnames` below. `black.vim` is absent
```
  1: /nix/store/6a48crrvrliyc29dzh7mgqpj7jyh0r9l-vimrc
  2: /nix/store/cgkw28bd5w9yi0psvglhw8c6phshlrvr-vimplugin-Vundle.vim-2023-08-19/autoload/vundle.vim
  3: /nix/store/cgkw28bd5w9yi0psvglhw8c6phshlrvr-vimplugin-Vundle.vim-2023-08-19/autoload/vundle/config.vim
  4: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/filetype.vim
  5: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/ftplugin.vim
  6: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/indent.vim
  7: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/colors/lists/default.vim
  8: ~/.vim/colors/flattown.vim
  9: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/syntax/syntax.vim
 10: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/syntax/synload.vim
 11: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/syntax/syncolor.vim
 12: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/getscriptPlugin.vim
 13: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/gzip.vim
 14: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/logiPat.vim
 15: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/manpager.vim
 16: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/matchparen.vim
 17: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/netrwPlugin.vim
 18: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/rrhelper.vim
 19: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/spellfile.vim
 20: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/tarPlugin.vim
 21: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/tohtml.vim
 22: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/vimballPlugin.vim
 23: /nix/store/nb09vgpi2vvkc05crq8pxqhxky3d5c8n-vim-full-9.0.2116/share/vim/vim90/plugin/zipPlugin.vim
```


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.4248.01885a071465`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290027
