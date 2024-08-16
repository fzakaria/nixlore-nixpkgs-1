From: "Jademalo" <Jademalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ReGreet module - Double settings definition and malformed toml
Date: Fri, 16 Aug 2024 11:06:04 +0000
Message-ID: <335082.c2293304283@nixpkgs.nixlore.dev>
In-Reply-To: <335082@nixpkgs.nixlore.dev>
References: <335082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335082#issuecomment-2293304283
X-GitHub-Login: Jademalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the fix for the headers issue is to instead change the section mentioned above to;
```nix
    programs.regreet.settings.gtk = {
      cursor_theme_name = cfg.cursorTheme.name;
      font_name = "${cfg.font.name} ${toString cfg.font.size}";
      icon_theme_name = cfg.iconTheme.name;
      theme_name = cfg.theme.name;
    };
```
This should put them under the right header when the toml is being generated, however I don't think this fixes the issue of the double definition when using a file path.
