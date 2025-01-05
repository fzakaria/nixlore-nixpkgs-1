From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Sun, 05 Jan 2025 21:41:35 +0000
Message-ID: <262802.c2571759555@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-2571759555
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, depending on how you use `nix-sops`, your issue could be resolved using the #312523.

Maybe I am doing it wrong, but it doesn't seem to work for me. This is my config:
```nix
services.forgejo.settings.security.SECRET_KEY_URI = config.sops.secrets."<name>".path;
```
But this results in app.ini containing both SECRET KEY AND SECRET_KEY_URI. This fails during startup.

__Edit:__ Since I am already here with users that are more familiar with it than myself: it doesn't seem like I can bootstrap a full installation using nix only. I still have to create an admin password using the UI. Is there no workaround for this? The "annoying" thing is setting up OAuth2 using OIDC, since I cannot do that from nix, too.
