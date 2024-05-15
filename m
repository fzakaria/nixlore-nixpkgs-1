From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.windows-nvim: dependency not found
Date: Wed, 15 May 2024 21:46:38 +0000
Message-ID: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
One of the dependencies of the plugin, `middleclass`, is not found by the plugin:
```
E5113: Error while calling lua chunk: ...ovimPackages/start/animation.nvim/lua/animation/init.lua:1: module 'middleclass' not found:                                                           
        no field package.preload['middleclass']                                                                                                                                                
        no file '/nix/store/kf5k5qa53g9rrsch256vqgnr7al080al-luajit-2.1.1693350652-env/share/lua/5.1/middleclass.lua'                                                                          
        no file '/nix/store/kf5k5qa53g9rrsch256vqgnr7al080al-luajit-2.1.1693350652-env/share/lua/5.1/middleclass/init.lua'                                                                     
        no file '/nix/store/kf5k5qa53g9rrsch256vqgnr7al080al-luajit-2.1.1693350652-env/lib/lua/5.1/middleclass.so'                                                                             
stack traceback:                                                                                                                                                                               
        [C]: in function 'require'                                                                                                                                                             
        ...ovimPackages/start/animation.nvim/lua/animation/init.lua:1: in main chunk                                                                                                           
        [C]: in function 'require'                                                                                                                                                             
        ...windows.nvim/lua/windows/lib/resize-windows-animated.lua:5: in main chunk                                                                                                           
        [C]: in function 'require'                                                                                                                                                             
        ...myNeovimPackages/start/windows.nvim/lua/windows/init.lua:8: in function 'setup'                                                                                                     
        /home/ozkutuk/.config/nvim/lua/extra.lua:297: in main chunk                                                                                                                            
        [C]: in function 'require'                                                                                                                                                             
        /home/ozkutuk/.config/nvim/init.lua:5: in main chunk
```
It is interesting, because the dependency is actually listed in the overrides:
```nix
  windows-nvim = super.windows-nvim.overrideAttrs {
    dependencies = with self; [ luaPackages.middleclass animation-nvim ];
  };
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312050
