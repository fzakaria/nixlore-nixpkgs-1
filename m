From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Tue, 29 Oct 2024 18:05:28 +0000
Message-ID: <351790.c2444995053@nixpkgs.nixlore.dev>
In-Reply-To: <351790@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#issuecomment-2444995053
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried running `nixpkgs-review` with the latest changes and it went fine for about 3 hours or so, but eventually my computer ran out of memory and was barely usable (I have 32 GB available but that was not enough), so I canceled the run. It seems that many Python packages needed to be rebuilt.

If that's on NixOS, you may want to adjust number of parallel jobs and cores per job because the defaults may be to aggressive for massive builds:
```nix
  nix.settings = {
    cores = 2;
    max-jobs = 16;
  };
```
(an example for a 32-core machine).
