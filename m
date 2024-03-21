From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waybar (nixos-unstable)
Date: Thu, 21 Mar 2024 00:40:02 +0000
Message-ID: <297518.c2010977315@nixpkgs.nixlore.dev>
In-Reply-To: <297518@nixpkgs.nixlore.dev>
References: <297518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297518#issuecomment-2010977315
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arthsmn How would I manually apply the fix in a flake? I'm sort of new to nixos so I would appreciate the help.

```nix
waybar.override {
    wireplumber = prev.wireplumber.overrideAttrs rec {
      version = "0.4.17";
      src = prev.fetchFromGitLab {
        domain = "gitlab.freedesktop.org";
        owner = "pipewire";
        repo = "wireplumber";
        rev = version;
        hash = "sha256-vhpQT67+849WV1SFthQdUeFnYe/okudTQJoL3y+wXwI=";
      };
    };
  };
```
