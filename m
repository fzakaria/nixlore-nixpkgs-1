From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FZF missing /share/fzf.
Date: Thu, 11 Apr 2024 16:33:38 +0000
Message-ID: <303381.c2050081791@nixpkgs.nixlore.dev>
In-Reply-To: <303381@nixpkgs.nixlore.dev>
References: <303381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303381#issuecomment-2050081791
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try adding to `environment.pathsToLink = "/share/fzf";` in your configuration.nix?

I tried putting `environment.pathsToLink = ["/usr/share/fzf"];` in my flake and it didn't actually link anything. I manually created the folder (I use impermanence, so it'll go away on reboot.) and it didn't get rid of the error. Instead I got:
```console
fzf_setup_using_base_dir:source:56: no such file or directory: /usr/share/fzf/key-bindings.zsh
[oh-my-zsh] fzf plugin: Cannot find fzf installation directory.
Please add `export FZF_BASE=/path/to/fzf/install/dir` to your .zshrc
```
I am pretty sure the issue is that the output for fzf-0.49.0 doesn't have share/fzf in it, which is what the fzf plugin is looking for.

These are the contents of the share directory in the output:
```console
┌─( ❄️ yaro@loki at 11:32:07 )─[ 10.10.255.124 ]──────────────( ~ 
├─{ zsh took 25ms 
└─< 😸 > ls /nix/store/psmylmimp0023yibdx1w76hf8zds0sjj-fzf-0.49.0/share      
 nvim   vim-plugins
```
By contrast, here is what I find in a previous version:
```console
┌─( ❄️ yaro@loki at 11:32:56 )─[ 10.10.255.124 ]──────────────( ~ 
├─{ zsh took 144ms 
└─< 😸 > ls /nix/store/sif8a7y7p7r7wxpww2inxfrckni69c1a-fzf-0.47.0/share           
 fish   fzf   nvim   vim-plugins
```
It's missing "fzf" which I think would be fairly important, no?
