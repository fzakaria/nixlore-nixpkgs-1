From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sat, 26 Apr 2025 19:24:13 +0000
Message-ID: <356477.c2832547012@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2832547012
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar

If you override `i18n.supportedLocales`, you'd need to orchestrate the original behavior of `i18n.defaultLocale`, `i18n.extraLocaleSettings`, etc. yourself.

For example, let's say you originally had the following setup:

```nix
i18n = {
  defaultLocale = "en_US.UTF-8";
  extraLocaleSettings = {
    LC_MESSAGES = "en_US.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };
};
```

This will get you:

```bash
nix-repl> config.i18n.supportedLocales
[
  "C.UTF-8/UTF-8"
  "en_US.UTF-8/UTF-8"
  "de_DE.UTF-8/UTF-8"
]
```

And now let's say you want to install an additional locale not tied to any system-wide settings. Naively, you might try:

```nix
i18n = {
  defaultLocale = "en_US.UTF-8";
  extraLocaleSettings = {
    LC_MESSAGES = "en_US.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };
  supportedLocales = [ "ja_JP.UTF-8/UTF-8" ];
};
```

But this will override all the previous options:

```bash
nix-repl> config.i18n.supportedLocales
[ "ja_JP.UTF-8/UTF-8" ]
```

So now you need to perform manual plumbing that you'd otherwise get for free. With this new option, the user can simply add:

```nix
i18n = {
  ...
  extraLocales = [ "ja_JP.UTF-8" ];
};
```

And get the results they're expecting:

```bash
nix-repl> config.i18n.supportedLocales
[
  "C.UTF-8/UTF-8"
  "en_US.UTF-8/UTF-8"
  "de_DE.UTF-8/UTF-8"
  "ja_JP.UTF-8/UTF-8"
]
```

I believe that this is a lot cleaner and more intuitive compared to the alternative of wiring everything together yourself.
