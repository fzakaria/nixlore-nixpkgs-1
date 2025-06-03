From: "k-soomro" <k-soomro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yaziPlugins.smart-enter and yaziPlugins.smart-paste: collision when attempting to install together
Date: Tue, 03 Jun 2025 00:21:09 +0000
Message-ID: <411347.c2932965747@nixpkgs.nixlore.dev>
In-Reply-To: <411347@nixpkgs.nixlore.dev>
References: <411347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411347#issuecomment-2932965747
X-GitHub-Login: k-soomro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to insatll them directly at first which wasn't working. So then I tried by providing them as arguments to `programs.yazi.plugins` as follows:

```nix
programs.yazi.plugins = with pkgs.yaziPlugins; {
        inherit smart-enter smart-filter full-border;
      };
```

This works. Might I suggest that it should be mentioned in the package description that this is how they're meant to be installed?
