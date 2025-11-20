From: "cortsf" <cortsf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Thu, 20 Nov 2025 21:54:06 +0000
Message-ID: <415116.c3560204407@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3560204407
X-GitHub-Login: cortsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ugliness is working for me now. The docker image shared by @isker has been failing for the last two weeks or so.


```
    user.services.invidious-companion = {
      enable = true;
      wantedBy = [ "default.target" ];
      environment = {
        SERVER_SECRET_KEY = "tauG1ohg2Kietaz4";
        PORT = "8282";
      };
      script = ''cd /absolute/path/to/invidious-companion-dir && ${pkgs.deno}/bin/deno task dev'';
    };
```

Should we make a package request, @GaetanLepage ?
