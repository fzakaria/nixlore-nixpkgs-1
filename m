From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: version 0.39.1 fails to build on aarch64-darwin (Darwin with Home-Manager)
Date: Mon, 10 Mar 2025 17:12:39 +0000
Message-ID: <388020.c2711288392@nixpkgs.nixlore.dev>
In-Reply-To: <388020@nixpkgs.nixlore.dev>
References: <388020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388020#issuecomment-2711288392
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit lazy and just disabled the install check for now:

```nix
{
  programs.kitty = {
    enable = true;

    package = pkgs.kitty.overrideAttrs (oldAttrs: {
      # https://github.com/NixOS/nixpkgs/issues/388020
      doInstallCheck = false;
    });
  };
}
```
