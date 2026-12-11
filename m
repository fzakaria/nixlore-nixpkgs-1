From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/geoclue: GeoIP lookup fails due to missing ip lookup method
Date: Fri, 11 Dec 2026 15:46:45 +0000
Message-ID: <598099.c7626005836@nixpkgs.nixlore.dev>
In-Reply-To: <598099@nixpkgs.nixlore.dev>
References: <598099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598099#issuecomment-7626005836
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not appear to be a dupe. The linked issue shows that location lookup succeeded, while setting the timezone failed. This issue is about failing to look up location at all.

I expect that the linked workaround would not work after updating to a nixpkgs version after https://github.com/NixOS/nixpkgs/pull/519210, since the geoclue config specification [was changed in 2.8.0](https://gitlab.freedesktop.org/geoclue/geoclue/-/blob/master/NEWS?ref_type=heads#L46) and requires an `[ip]` section now:

```
  environment.etc."geoclue/conf.d/99-ip.conf" = lib.mkIf config.services.geoclue2.enable {
    text = ''
      [ip]
      enable=true
      method=ichnaea
    '';
  };
```
