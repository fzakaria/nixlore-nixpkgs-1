From: "johanneskastl" <johanneskastl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between vimPlugins.vim-vagrant and vimPlugins.ansible-vim
Date: Thu, 28 Nov 2024 09:56:38 +0000
Message-ID: <354514.c2505703583@nixpkgs.nixlore.dev>
In-Reply-To: <354514@nixpkgs.nixlore.dev>
References: <354514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354514#issuecomment-2505703583
X-GitHub-Login: johanneskastl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply. I have them in my home-manager configuration.

```
[...]
  home.packages = with pkgs; [
[...]
    vimPlugins.ansible-vim
[...]
  ]
[...]
```

On another machine I did something different, and have this in the home-manager configuration:

```
[...]
  programs.vim = {
    plugins = with pkgs.vimPlugins; [
      ansible-vim
[...]
```

But I just noticed I might have a duplicate declaration, i.e. both of the ways above, on one machine. Maybe this collides?

I'll check and report back...
