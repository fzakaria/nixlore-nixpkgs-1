From: "modulitos" <modulitos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-mechanize (calibre dependency)
Date: Sat, 20 Apr 2024 20:24:20 +0000
Message-ID: <305577.c2067773473@nixpkgs.nixlore.dev>
In-Reply-To: <305577@nixpkgs.nixlore.dev>
References: <305577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305577#issuecomment-2067773473
X-GitHub-Login: modulitos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue as well, and was able to work around it by disabling the tests in the `mechanize` package, and then overriding `calibre` to use the new custom package:

```
let
  custom_mech = pkgs.python311Packages.mechanize.overridePythonAttrs
    (old: { doCheck = false; });
  custom_calibre = pkgs.calibre.override (old: {
    python3Packages = old.python3Packages // { mechanize = custom_mech; };
  });
in {
  # or just "packages = with pkgs" if you're not using HM:
  home.packages = with pkgs; [ 
    custom_calibre
  ];
}
```

Here's the thread on the NixOS discourse: https://discord.com/channels/568306982717751326/1231143510514733066
Shoutout to @tomodachi94 who guided me towards the workaround!
