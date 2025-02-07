From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Enable IPv6 by default
Date: Fri, 07 Feb 2025 15:07:25 +0000
Message-ID: <361016.c2643200310@nixpkgs.nixlore.dev>
In-Reply-To: <361016@nixpkgs.nixlore.dev>
References: <361016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361016#issuecomment-2643200310
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO the whole point of enabling avahi is being able to resolve *.local domains and being resolveable as well. The currently required configuration to do that is big:
>
> ```
> services.avahi = {
>   enable = true;
>   nssmdns6 = true;
>   nssmdns4 = true;
>   publish.addresses = true;
>   publish.enable = true;
>   ipv6 = true;
> };
> ```
>
> On other distributions like arch this just works™ Does anyone see any issue with making that the default apart from `avahi.enable`?

NixOS < 16.03 only required `services.avahi = { enable = true; nssmdns = true; };` (not sure about ipv6, but at least the rest). The `...publish = ` settings were added in NixOS 16.03. Maybe you'll find some reasoning behind the smaller and smaller feature set of `services.avahi.enable = true` in git log?
