From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Fri, 26 Jul 2024 21:44:54 +0000
Message-ID: <273536.c2253549766@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2253549766
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the option, it is a nixpkgs option, and I used it in a nix shell on CentOS, so it isn't exclusive to NixOS. However, the code pattern I often see in nixpkgs is to do something like this:

r-packages.nix 
``` 
{...
, withCudu = ? false
...}:

if withCuda ....

```

Then by default, CUDA is off, but users can override it for the R package set, and NixOS can override it according to `config.cudaSupport`. (This is non-functional pseudo-code of course).

If `config.cudaSupport` is part of nixpkgs, not NixOS, then we shouldn't even need that.
