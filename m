From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Tue, 29 Apr 2025 14:22:06 +0000
Message-ID: <356477.c2839125803@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2839125803
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this:

```
> cd /tmp
> git clone --branch extra-locales --depth=1 'https://github.com/musjj/nixpkgs'
> cd nixpkgs; rm -rf .git; cd ..
> git clone --depth=1 'https://github.com/Misterio77/nix-starter-configs/'
> cd nix-starter-configs/minimal
> nix flake update --override-input nixpkgs /tmp/nixpkgs
> # edit nixos/configuration.nix to include your snippet
> nixos-rebuild dry-build --flake '.#your-hostname'
building the system configuration...
warning: Git tree '/tmp/nix-starter-configs' is dirty
evaluation warning: `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
                    and it seems you are using `i18n.supportedLocales` and forgot to
                    include some locales specified in `i18n.defaultLocale`,
                    `i18n.extraLocales` or `i18n.extraLocaleSettings`.

                    If you're trying to install additional locales not specified in
                    `i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding
                    only those locales to `i18n.extraLocales`.
```

The third line is required for reproducing the warning. I don't know why.
