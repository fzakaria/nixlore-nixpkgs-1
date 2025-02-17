From: "gam-phon" <gam-phon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ta-lib: 0.4.0 -> 0.6.2
Date: Mon, 17 Feb 2025 21:22:26 +0000
Message-ID: <370195.c2664096174@nixpkgs.nixlore.dev>
In-Reply-To: <370195@nixpkgs.nixlore.dev>
References: <370195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370195#issuecomment-2664096174
X-GitHub-Login: gam-phon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp I override it and it is working fine
```
myta = pkgs."ta-lib".overrideAttrs {
      meta.platforms = nixpkgs.lib.platforms.unix;
    };
```
So I think we can change it to `platforms = platforms.unix;`

I am using [ta-lib with python](https://github.com/TA-Lib/ta-lib-python) and installing it through pip since there is no `python312Packages.ta-lib` I had issues, I fix it by exposing 2 environments variables as suggested in project [README](https://github.com/TA-Lib/ta-lib-python). 
```
env.TA_LIBRARY_PATH = "${myta}/lib";
env.TA_INCLUDE_PATH = "${myta}/include";
```
