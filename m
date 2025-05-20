From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Tue, 20 May 2025 17:43:07 +0000
Message-ID: <408307.c2895313756@nixpkgs.nixlore.dev>
In-Reply-To: <408307@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#issuecomment-2895313756
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jansol please share with us the full details of the locale settings you wish to set. I believe your usecase should be covered with the changes here

Right, I misread the diff & got sidetracked by the split extraLocaleSettings/localeCharsets tests.

What I want to do is basically
```nix
i18n = {
  defaultLocale = "en_US.UTF-8";
  extraLocales = [
    "en_US.UTF-8/UTF-8"
    "de_DE.UTF-8/UTF-8"
    "de_DE/ISO-8859-1"
  ];
};
```

Which does indeed seem to be possible now.
