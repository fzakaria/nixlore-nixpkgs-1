From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Thu, 19 Sep 2024 18:50:20 +0000
Message-ID: <340707.c2361929486@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2361929486
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that propagating a normal `libxml2` is the only thing that can cause this failure? Because `netcdf` uses the normal `libxml2` but it doesn't propagate it. I tried to override that too but it didn't help:

```nix
(netcdf.override { libxml2 = libxml2.override { enableHttp = true; }; })
```
