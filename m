From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LunarVim: `nvim-treesitter` error
Date: Sun, 19 May 2024 19:29:12 +0000
Message-ID: <312971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312971
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

About a week ago, I started seeing this error message at LV launch:
```
Failed to source `/home/cig0/.local/share/lvim/site/pack/lazy/opt/nvim-treesitter/plugin/nvim-treesitter.lua`
                                                                                                                                                                                                           
vim/_editor.lua:0: BufReadPre Autocommands for "*"..script nvim_exec2() called at BufReadPre Autocommands for "*":0../home/cig0/.local/share/lvim/site/pack/lazy/opt/bigfile.nvim/after/plugin/bigfile.lua.
.nvim_exec2() called at /home/cig0/.local/share/lvim/site/pack/lazy/opt/bigfile.nvim/after/plugin/bigfile.lua:0../home/cig0/.local/share/lvim/site/pack/lazy/opt/nvim-treesitter/plugin/nvim-treesitter.lua
: Vim(source):E5113: Error while calling lua chunk: ...d-0.10.0/share/nvim/runtime/lua/vim/treesitter/query.lua:651: Overriding existing predicate has-ancestor?                                           
stack traceback:                                                                                                                                                                                           
^I[C]: in function 'error'                                                                                                                                                                                 
^I...d-0.10.0/share/nvim/runtime/lua/vim/treesitter/query.lua:651: in function 'add_predicate'                                                                                                             
^I...nvim-treesitter/lua/nvim-treesitter/query_predicates.lua:74: in main chunk                                                                                                                            
^I[C]: in function 'require'                                                                                                                                                                               
^I...te/pack/lazy/opt/nvim-treesitter/lua/nvim-treesitter.lua:8: in main chunk                                                                                                                             
^I[C]: in function 'require'                                                                                                                                                                               
^I...pack/lazy/opt/nvim-treesitter/plugin/nvim-treesitter.lua:9: in main chunk                                                                                                                             
^I[C]: in function 'nvim_exec2'                                                                                                                                                                            
^Ivim/_editor.lua: in function 'cmd'                                                                                                                                                                       
^I...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:438: in function <...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:437>                                                           
^I[C]: in function 'xpcall'                                                                                                                                                                                
^I...                                                                                                                                                                                                      
^Ivim/_editor.lua: in function 'cmd'                                                                                                                                                                       
^I...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:438: in function <...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:437>                                                           
^I[C]: in function 'xpcall'                                                                                                                                                                                
^I...lvim/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/util.lua:110: in function 'try'                                                                                                                       
^I...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:437: in function 'source'                                                                                                                    
^I...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:396: in function 'source_runtime'                                                                                                            
^I...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:367: in function 'packadd'                                                                                                                   
^I...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:304: in function '_load'                                                                                                                     
^I...im/site/pack/lazy/opt/lazy.nvim/lua/lazy/core/loader.lua:180: in function 'load'                                                                                                                      
^I.../pack/lazy/opt/lazy.nvim/lua/lazy/core/handler/event.lua:33: in function <.../pack/lazy/opt/lazy.nvim/lua/lazy/core/handler/event.lua:26>                                                             
                                                                                                                                                                                                           
# stacktrace:                                                                                                                                                                                              
  - vim/_editor.lua:0 _in_ **cmd**                                                                                                                                                                         
  - /bigfile.nvim/lua/bigfile/init.lua:77 _in_ **configure_treesitter_disable**                                                                                                                            
  - /bigfile.nvim/lua/bigfile/init.lua:117 _in_ **setup**                                                                                                                                                  
  - /bigfile.nvim/after/plugin/bigfile.lua:7                                                                                                                                                               
  - vim/_editor.lua:0 _in_ **cmd**                                                                                                                                                                         
Press ENTER or type command to continue             
```
I tried removing the plugin directory inside `.local/share`, but the error shows up again.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch LunarVim
2. Open a file (any type of file)
3. ...

### Expected behavior
No error message message should appear.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://github.com/NixOS/nixpkgs/assets/394089/8f3a29c3-0244-48bb-b81b-a2ebca7c9446)

### Additional context
I've used this package for almost a month and have never seen this error before.

### Notify maintainers
@ProminentRetail

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.05 (Uakari), 24.05.20240517.4a6b83b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312971
