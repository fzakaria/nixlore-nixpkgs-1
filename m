From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpadneo: 0.9.6 -> 0.9.6-unstable-2024-03-10
Date: Wed, 20 Mar 2024 12:50:54 +0000
Message-ID: <296702.c2009494693@nixpkgs.nixlore.dev>
In-Reply-To: <296702@nixpkgs.nixlore.dev>
References: <296702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296702#issuecomment-2009494693
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the late reply, RIP this PR then. But you're right, I also don't want to ruin other's computer because of this unstable release lol

but for posterity I will leave other's this

```nix
  boot.extraModulePackages = with config.boot.kernelPackages; [
    # For controller
    (
      xpadneo.overrideAttrs (o: rec {
        src = pkgs.fetchFromGitHub {
          owner = "atar-axis";
          repo = "xpadneo";
          rev = "be25f7ba836fba99def5d7bc85fcf26696a2fbf9";
          hash = "sha256-l8O6rNbA7xn/zZWaccyr2M4ZkcSHxPH1ohptW+UFgxo=";
        };
      })
    )
  ];

  boot.kernelModules = [
    "hid_xpadneo"
  ];
```
