From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pretix gives "Unknown Host" error
Date: Wed, 07 Aug 2024 02:33:38 +0000
Message-ID: <332779.c2272502849@nixpkgs.nixlore.dev>
In-Reply-To: <332779@nixpkgs.nixlore.dev>
References: <332779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332779#issuecomment-2272502849
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's set to the right thing too. We basically have
```
let
  hostName = tickets.example.com;
in
services.pretix = {
  nginx.domain = hostName;
  settings.pretix.url = "https://${hostName}";
};
```
And navigating to `https://<hostName>` clearly connects to pretix, since we get the unknown hostname page from pretix. I also checked the generated pretix config file and it has the `[pretix]` section with `url=https://<hostName>` set
