From: "Damianu" <Damianu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong timezone in Proton
Date: Thu, 17 Oct 2024 13:35:14 +0000
Message-ID: <338266.c2419568331@nixpkgs.nixlore.dev>
In-Reply-To: <338266@nixpkgs.nixlore.dev>
References: <338266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338266#issuecomment-2419568331
X-GitHub-Login: Damianu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well if it helps anyone here's my hacky fix that doesn't require env -u TZ for every game:
```nix
    programs.steam.package = pkgs.steam.override {
      extraBwrapArgs = [ "--unsetenv TZ" ];
    };
  };
```
Note that it's unsetting the variable not setting it to empty, as setting it to empty doesn't work.

As for it being an upstream issue... I couldn't find any unsolved bug reports in wine/proton about this.
