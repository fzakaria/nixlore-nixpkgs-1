From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.morph-browser: init at 1.1.0
Date: Tue, 23 Jan 2024 17:44:39 +0000
Message-ID: <262433.c1906597633@nixpkgs.nixlore.dev>
In-Reply-To: <262433@nixpkgs.nixlore.dev>
References: <262433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262433#issuecomment-1906597633
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For getting proper graphics in testing (normally Lomiri / its NixOS module would set this up):

```sh
env UITK_ICON_THEME=suru XDG_DATA_DIRS="$(nix-build --no-out-link . -A lomiri.suru-icon-theme)"/share:$XDG_DATA_DIRS "$(nix-build --no-out-link . -A lomiri.morph-browser)"/bin/morph-browser
```

Edit: I also added a VM test to check that the browser
- launches
- displays content
- applies requested localisation
