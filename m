From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre-web: kobo support broken
Date: Sun, 11 May 2025 12:06:07 +0000
Message-ID: <405974.c2869814732@nixpkgs.nixlore.dev>
In-Reply-To: <405974@nixpkgs.nixlore.dev>
References: <405974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405974#issuecomment-2869814732
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this and fixed it with

```
  services.calibre-web = {
    enable = true;
    package = pkgs.calibre-web.overridePythonAttrs (old: rec {
      dependencies = old.dependencies ++ old.optional-dependencies.kobo;
    });
  };
```

This is pretty unintuitive; I had to dig into https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md to figure it out. At the very least this regression and fix should be documented somewhere.
