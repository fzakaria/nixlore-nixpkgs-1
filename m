From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_tools: fix build
Date: Thu, 06 Feb 2025 15:50:29 +0000
Message-ID: <379785.c2640209297@nixpkgs.nixlore.dev>
In-Reply-To: <379785@nixpkgs.nixlore.dev>
References: <379785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379785#issuecomment-2640209297
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the issue was that you concatenated the two flags on darwin, so in the end it was giving:
```nix
NIX_LDFLAG = "-lxml2-liconv";
```
Which was obviously not working.
