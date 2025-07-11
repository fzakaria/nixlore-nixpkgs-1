From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-desktop/kwin: kwin crashing on login
Date: Fri, 11 Jul 2025 07:36:47 +0000
Message-ID: <420137.c3061046205@nixpkgs.nixlore.dev>
In-Reply-To: <420137@nixpkgs.nixlore.dev>
References: <420137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420137#issuecomment-3061046205
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to the new nixpkgs-unstable and adding this overlay fixed it for me:

```nix
final: prev: {
  kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
    extra-cmake-modules = kprev.extra-cmake-modules.overrideAttrs (old: rec {
      version = "6.16.0-rc1";
      src = prev.fetchFromGitLab {
        domain = "invent.kde.org";
        owner = "frameworks";
        repo = "extra-cmake-modules";
        tag = "v${version}";
        hash = "sha256-pXiTJ+YRz+Q2B55w0BQyEpPixNsyJMyxy3jICrJR0NM=";
      };
      patches = [ ];
    });
    kconfig = kprev.kconfig.overrideAttrs (old: rec {
      version = "6.16.0-rc1";
      src = prev.fetchFromGitLab {
        domain = "invent.kde.org";
        owner = "frameworks";
        repo = "kconfig";
        tag = "v${version}";
        hash = "sha256-XSeaXP86y8yX3nSHiRe5l8Ai/R1sMG2bC8uUKHbGCnw=";
      };
    });
  });
}

```
