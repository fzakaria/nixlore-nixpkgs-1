From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grocy: can't set all settings declaratively
Date: Sun, 19 Nov 2023 23:37:01 +0000
Message-ID: <266852.c1818016086@nixpkgs.nixlore.dev>
In-Reply-To: <266852@nixpkgs.nixlore.dev>
References: <266852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266852#issuecomment-1818016086
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be interested in implementing this. If we're generating the configuration dynamically from an attribute set (i.e. not relying on a list of hard-coded options), how would this interact with the current `settings` structure?

For example, if we implemented it such that users could do:
```nix
services.grocy = {
  enable = true;
  settings = {
    # These are dynamically turned into Setting() calls, they aren't explicitly
    # listed in grocy.nix.
    CULTURE = "en";
    CURRENCY = "USD";
    CALENDAR_FIRST_DAY_OF_WEEK = 1;
    CALENDAR_SHOW_WEEK_OF_YEAR = true;
  };
};
```

How would we continue to handle the current style?
```nix
services.grocy = {
  enable = true;
  settings = {
    # These don't match Grocy's naming of the settings, so we can't easily
    # generate Setting() calls from them.
    culture = "en";
    currency = "USD";
    calendar.firstDayOfWeek = 1;
    calendar.showWeekNumber = true;
  };
};
```

Would we just implement some special handling for the old attributes and map them to their new equivalents (and maybe also mark them as deprecated?).

Also, is there a preference between using environment variables and the `settingoverrides` method? It looks like the environment variables would have to be defined in PHP-FPM's configuration which doesn't seem ideal.
