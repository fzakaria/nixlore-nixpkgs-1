From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 15:52:24 +0000
Message-ID: <356477.c2835713870@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2835713870
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a minimal reproduction, I inserted your snippet verbatim into https://github.com/Misterio77/nix-starter-configs/blob/main/minimal/nixos/configuration.nix and pointed its `nixpkgs` flake url to my fork. And it seems to work for me:

```nix
nix-repl> config.warnings
[ "`i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,\nand it seems you are using `i18n.supportedLocales` and forgot to\ninclude some locales specified in `i18n.defaultLocale`,\n`i18n.extraLocales` or `i18n.extraLocaleSettings`.\n\nIf you're trying to install additional locales not specified in\n`i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding\nonly those locales to `i18n.extraLocales`.\n" ]
```

Then I changed your snippet to:

```nix
i18n = {
  defaultLocale = "he_IL.UTF-8";
  supportedLocales = [
    "he_IL.UTF-8/UTF-8"
  ];
};
```

And it also works as expected (no warnings):

```nix
nix-repl> config.warnings
[ ]
```

Not sure why it's not working for you. Have you used the correct branch in my fork? Try adding `i18n.extraLocales`, if a build error occurs, then you're probably not in my branch. You might also be tracking an outdated commit, try `nix flake update nixpkgs`.
