From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Wed, 19 Jun 2024 21:25:57 +0000
Message-ID: <320836.c2179474514@nixpkgs.nixlore.dev>
In-Reply-To: <320836@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#issuecomment-2179474514
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's no good solution here. If someone has this for example:

```nix
services.nginx.virtualHosts."${config.services.bluemap.host}" = {
  enableACME = true;
  forceSSL = true;
};
```

their nginx config will break at runtime completely silently in a probably hard to debug way. This is very relevant since I expect setting these kinds of settings would be very common.

I dont think either solution has a large impact so none of this is really important. The module is less than a month old, and has probably very very few users. But I'm erring towards just cleanly breaking at build time and ripping the band-aid off.

I could probably easily be swayed either way
