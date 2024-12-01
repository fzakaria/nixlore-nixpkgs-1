From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 01 Dec 2024 08:36:51 +0000
Message-ID: <354543.c2509635310@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2509635310
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that most people don't actively use all nerd fonts, and hence we decided that a package that would simply take all fonts is not worth it, and it is very expensive in terms of closure size. However, you should be able to do something like this:

```nix
environment.systemPackages = with pkgs; [
  # ...
] + (builtins.attrValues pkgs.nerd-fonts);
```

Or with the following approach:

```nix
environment.systemPackages = builtins.attrValues {
  inherit (pkgs)
    # ...
} + (builtins.attrValues pkgs.nerd-fonts);
```
