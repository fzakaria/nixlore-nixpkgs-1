From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-bin: dollar sign should be escaped
Date: Sun, 30 Jun 2024 15:46:56 +0000
Message-ID: <323520.r2150075105@nixpkgs.nixlore.dev>
In-Reply-To: <323520@nixpkgs.nixlore.dev>
References: <323520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323520#pullrequestreview-2150075105
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@rennsax I could indeed reproduce this. Thank your catching that. 

The "$@" indeed evaluates to `installPhase` and is appended as an argument which leads to that GUI error. However, after clicking it away libreoffice continues to working properly. 

@7c6f434c I never noticed this because I am using home-manager which did not use the generated script and instead directly linked to the `Applications` folder:

```nix
# ... home manager config
file         = 
        {
            "Applications/home-manager".source =
            let apps = pkgs.buildEnv
            {
                name = "home-manager-apps";
                paths = config.home.packages;
                pathsToLink = "/Applications";
            };
            in
            lib.mkIf pkgs.stdenv.targetPlatform.isDarwin "${apps}/Applications";
        };
```

Reviewed-by: tricktron <tricktron@users.noreply.github.com>
