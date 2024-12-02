From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Enable IPv6 by default
Date: Mon, 02 Dec 2024 08:51:38 +0000
Message-ID: <361016.c2510919782@nixpkgs.nixlore.dev>
In-Reply-To: <361016@nixpkgs.nixlore.dev>
References: <361016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361016#issuecomment-2510919782
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know why the options `nssmdns4` and `nssmdns6` default to false as well?

IMO the whole point of enabling avahi is being able to resolve *.local domains and being resolveable as well. The currently required configuration to do that is big:

```
services.avahi = {
  enable = true;
  nssmdns6 = true;
  nssmdns4 = true;
  publish.addresses = true;
  publish.enable = true;
  ipv6 = true;
};
```
On other distributions like arch this just works™
Does anyone see any issue with making that the default apart from `avahi.enable`?
