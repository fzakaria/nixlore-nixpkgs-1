From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GDM/Gnome: make login screen icon configurable
Date: Thu, 04 Jan 2024 08:49:09 +0000
Message-ID: <278516.c1876720531@nixpkgs.nixlore.dev>
In-Reply-To: <278516@nixpkgs.nixlore.dev>
References: <278516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278516#issuecomment-1876720531
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar you mean something like this ? 
```nix
config = {
  programs.dconf.profiles.gdm.databases = [
    {
      settings = {
        "org.gnome.login-screen" = {
          logo = "./path/to/logo";
        };
      };
    }
  ];
};

```

I've tried this, but it won't work. Is it possible, that the built in override in the gdm derivation overlays any other change ?
