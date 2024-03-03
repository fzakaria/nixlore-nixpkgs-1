From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Sun, 03 Mar 2024 05:37:34 +0000
Message-ID: <291451.c1975049325@nixpkgs.nixlore.dev>
In-Reply-To: <291451@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#issuecomment-1975049325
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just copying things mentioned from matrix about it:
> 
> ```
> DRI driver not from this Mesa build ('23.1.9' vs '24.0.1')
> failed to bind extensions
> ```
> 
> this is because of mesa mismatch, because you most likely tested it from your nixpkgs fork while having system on `nixos-23.11`. Apps that use mesa with version different from your system tend to have these errors and generally either crash or don't display anything.
> 
> Not sure if other login issue mentioned is related to that. I tried both building it from `nixos-23.11` (same as my system) and `nixos-unstable` and both seemed to work fine. From `nixos-unstable` it produced same errors (because my system has different mesa), but showed client window fine. I could login and see mail.
> 
> @shad0wcrawl3r Your error is most likely from another problem with graphical apps - you may need to run it with: https://github.com/nix-community/nixGL on non-NixOS distros.

This is what I feared - that my zoho mail account itself was broken somehow. I didn't think the mesa driver was the issue either. The error seems like an upstream issue - though I'm not sure.
