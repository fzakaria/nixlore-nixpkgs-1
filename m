From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Sun, 05 Jan 2025 22:17:13 +0000
Message-ID: <262802.c2571768693@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-2571768693
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi, depending on how you use `nix-sops`, your issue could be resolved using the #312523.
>
> Maybe I am doing it wrong, but it doesn't seem to work for me. This is my config:
>
> ```nix
> services.forgejo.settings.security.SECRET_KEY_URI = config.sops.secrets."<name>".path;
> ```
>
> But this results in app.ini containing both SECRET KEY AND SECRET_KEY_URI. This fails during startup.

You want to use
```nix
services.forgejo.secrets.security.SECRET_KEY = lib.mkForce config.sops.secrets."<name>".path;
```
instead.

> **Edit:** Since I am already here with users that are more familiar with it than myself: it doesn't seem like I can bootstrap a full installation using nix only. I still have to create an admin password using the UI. Is there no workaround for this? The "annoying" thing is setting up OAuth2 using OIDC, since I cannot do that from nix, too.

You could chain-in another systemd service which invokes a bunch of `gitea admin` commands to create users and bootstrap auth.
Specifically `gitea admin user create` and `gitea admin auth add-oauth`.

Note that you should use `lib.getExe config.services.forgejo.package`, as the binary may get renamed from `gitea` to `forgejo` in the future and to sort out the confusion around `pkgs.forgejo-lts` and `pkgs.forgejo` so you don't end up version-mismatching stuff.

If you want to have native support for "provisioning" a Forgejo instance using `nixos/forgejo`, consider opening another issue, so this stays on-topic.

Personally, I don't think this is really needed within the NixOS module and better fitted for something out of tree, but this is just me and my opinion.
A lot of other maintainers stepped upped helping to maintain Forgejo in NixOS/nixpkgs, so don't consider this an authoritative answer and rather feel incentivized to open the issue.
Don't forget to ping all Forgejo maintainers :)
