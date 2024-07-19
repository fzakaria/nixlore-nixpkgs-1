From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 126.0.6478.126 -> 126.0.6478.182
Date: Fri, 19 Jul 2024 08:28:28 +0000
Message-ID: <328359.c2238650099@nixpkgs.nixlore.dev>
In-Reply-To: <328359@nixpkgs.nixlore.dev>
References: <328359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328359#issuecomment-2238650099
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, @JohnRTitor - I don't think the version test should stay in, given that it won't run in Hydra anyway? See example run [here](https://github.com/NixOS/nixpkgs/pull/328359/checks?check_run_id=27653236948) with output:

```
       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "google-chrome"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
