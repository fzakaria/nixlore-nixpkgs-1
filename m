From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie should be independent of cinnamon
Date: Mon, 29 Jan 2024 08:39:57 +0000
Message-ID: <282584.c1914211433@nixpkgs.nixlore.dev>
In-Reply-To: <282584@nixpkgs.nixlore.dev>
References: <282584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282584#issuecomment-1914211433
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkForce and mkDefault are functions which you put before the value, changing the overwrite priority of that value.

In your case it would look something like this:
```nix
environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = lib.mkForce "/nix/store/ynzry4q4ww1664z8293rqvbykfigznfy-cinnamon-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
```

Also don't forget to include lib in your input in this case.
