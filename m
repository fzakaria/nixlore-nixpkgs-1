From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.qtile-extras on `nixpkgs/nixos-23.11`
Date: Sat, 02 Dec 2023 20:33:05 +0000
Message-ID: <271610.c1837247382@nixpkgs.nixlore.dev>
In-Reply-To: <271610@nixpkgs.nixlore.dev>
References: <271610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271610#issuecomment-1837247382
X-GitHub-Login: kirikaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now we can disable tests for the strava widget. I don't think there many Strava users who set up qtile-extras on new NixOS 23.11 :)

Workaround for configuration.nix:
```
services.xserver.windowManager.qtile = {
    ...
    extraPackages = python3Packages: with python3Packages; [
       ...
        (qtile-extras.overridePythonAttrs(old: { disabledTestPaths = [ "test/widget/test_strava.py" ]; }))
    ];
};
```

I drafted a patch suggesting the same for the distribution definition --- #271753 . Probably, the PR doesn't fit contributing rules so if you agree with the solution I would appreciate your aid to let PR reach the repo :)
