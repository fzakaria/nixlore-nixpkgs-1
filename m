From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Wed, 26 Nov 2025 10:43:18 +0000
Message-ID: <384729.c3580713853@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-3580713853
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for anyone still following this, the above changes on `config.font` worked. Right now I can reliably reproduce that `wezterm --skip-config ls-fonts --codepoints=e6b8` crashes but `wezterm ls-fonts --codepoints=e6b8` (not skipping config) does not.

If you're using `nix-darwin`, this is how you could add fonts in your config:
```
fonts.packages = [ pkgs.nerd-fonts.hack ];
```
