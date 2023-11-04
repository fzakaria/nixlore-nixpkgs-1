From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sat, 04 Nov 2023 02:53:45 +0000
Message-ID: <261103.c1793315026@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1793315026
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I installed using your package, and it mostly works, except it cannot create or access ~/.config/lvim/config.lua on the first run. Somehow though, this error went away on the next run. The nerdfont iconset doesn't seem to be included as a dependency, and manually adding nerdfonts to the devshell doesn't seem to fix it

Fonts are working fine for me on kitty (using Home Manager):

```nix
programs.kitty = {
  enable = true;
  font.name = "MesloLGM Nerd Font Mono";
};
```

> Lvim downloads and builds some of its tools at runtime. Some of these are rust. So not all the language integration will work without cargo.

Yes, but it's probably best to leave it up to the user by default; not everyone will need all of these installed.

> Ok, I installed using your package, and it mostly works, except it cannot create or access ~/.config/lvim/config.lua on the first run. Somehow though, this error went away on the next run. 

This is bizarre; I've specifically included a fix for this in the launch script. If you rename `config.lua` to `config_.lua` and launch LunarVim, does the error still occur, or does `config.lua` get created this time?

> So yeah, if that quirk is by design, I would say everything works well for me. If not, that was my only issue.

This should work (note that this will be switched to none-ls on the next LunarVim release):
```lua
lvim.plugins = {
  {
    "jose-elias-alvarez/null-ls.nvim",
    config = function()
      require("lvim.lsp.null-ls.formatters").setup {
        {
          exe = "nixpkgs-fmt",
          filetypes = { "nix" }
        }
      }
    end
  }
}
```

This likely has to do with LunarVim not expecting a pre-existing configuration on the first run.
