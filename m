From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 16:07:00 +0000
Message-ID: <356477.c2835762696@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2835762696
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce the warning.

(quick note how this change could be made backwards-compatible)
Add this to the module, and remove the default value for the supportedLocales option.
This will ensure the option continues to work.
```nix
i18n.supportedLocales = lib.unique (
  [
    "C.UTF-8/UTF-8"
    "en_US.UTF-8/UTF-8"
  ]
  ++ aggregatedLocales
);
```
