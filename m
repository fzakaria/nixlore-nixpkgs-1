From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sun, 27 Apr 2025 09:21:34 +0000
Message-ID: <356477.r2797576654@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#pullrequestreview-2797576654
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> @doronbehar
> 
> If you override `i18n.supportedLocales`, you'd need to orchestrate the original behavior of `i18n.defaultLocale`, `i18n.extraLocaleSettings`, etc. yourself.

I understand now the orchestration issue you are experiencing. I just tend to vote against adding a new option, because it feels rather complex and confusing already the fact we have two settings with which one can install locales in their system - `i18n.extraLocaleSettings` and `i18n.supportedLocales`. Not to mention the fact that this `i18n` is module is one of the 1st modules one uses when configuring their NixOS, meaning it should be as beginner friendly as possible.

To be a bit more specific, I disagree with this claim:

> Naively, you might try:
> 
> ```nix
> i18n = {
>   defaultLocale = "en_US.UTF-8";
>   extraLocaleSettings = {
>     LC_MESSAGES = "en_US.UTF-8";
>     LC_TIME = "de_DE.UTF-8";
>   };
>   supportedLocales = [ "ja_JP.UTF-8/UTF-8" ];
> };
> ```

I think the naive thing to think without reading the Nix code, is to simply understand the `supportedLocales` as "what locales to install" and `defaultLocale` and `extraLocaleSettings` as "what locales to use". I use NixOS for ~5 years and I never imagined there is a hidden logic that can spare me from writing `supportedLocales` that are mentioned in `defaultLocale` and `extraLocaleSettings` - I simply assumed that I have to put in `supportedLocales` locales that I use in `defaultLocale` and `extraLocaleSettings`, otherwise I'd experience ugly errors when using my OS.

I tend to suggest a different change: The Nix code should `throw` an evaluation error if the user's explicitly configured `supportedLocales` that don't include the locales used in `defaultLocale` and `extraLocaleSettings`. What do you think about this idea?
