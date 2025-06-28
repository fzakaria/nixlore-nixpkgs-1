From: "e-v-o-l-v-e" <e-v-o-l-v-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 28 Jun 2025 20:22:23 +0000
Message-ID: <363992.c3016015201@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-3016015201
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey stupid question but I can't find the answer. How to use that PR ? I tried to use directly `inputs.zen` in packages of `inputs.zen.packages...` but nothing seems to work.

adding it to your inputs just make it available to your system, _should you want to use it_, you still have to import and enable it, for example with home-manager (this one is from 0xc000022070's flake, the names may not be the same here) : 
```nix
{
  # home.nix
  imports = [
    inputs.zen-browser.homeModules.beta
    # or inputs.zen-browser.homeModules.twilight
    # or inputs.zen-browser.homeModules.twilight-official
  ];

  programs.zen-browser.enable = true;
}
```

I recommend https://github.com/0xc000022070/zen-browser-flake
