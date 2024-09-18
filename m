From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: ModuleNotFoundError: No module named 'gtts'
Date: Wed, 18 Sep 2024 05:16:12 +0000
Message-ID: <342698.c2357515917@nixpkgs.nixlore.dev>
In-Reply-To: <342698@nixpkgs.nixlore.dev>
References: <342698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342698#issuecomment-2357515917
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While just adding the `gtts` python package is sufficient

```nix
services.home-assistant = {
  extraPackages = python3Packages: with python3Packages; [ gtts ];
  # or (see below)
  extraComponents = [ "google_translate" ];
};
```

The hass module already maps the `google_translate` integration as requiring the `gtts` package, the issue is that the `google_translate` integration is not one of the default integration yet a fresh install of home-assistant has the `google_translate` present anway.

I guess we should either just add `google_translate` to the `defaultIntegrations` list or figure out why it's included in the base install and remove it (unless manually added).
