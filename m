From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 15:42:15 +0000
Message-ID: <296679.c2025530960@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2025530960
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to further complicate things.. but I just went and looked at my own prod
instances of ocis (I have several, not running on nixos, something I hope to
change :D).

In order to get ocis to work properly with my IDP (like keycloak) I had to
supply a [`config/proxy.yaml`](https://doc.owncloud.com/ocis/next/deployment/services/s-list/proxy.html#automatic-role-assignments) file to set some settings that are *not* available to set as environment variables.

In our current version of the module there is no easy way to drop config a file
into `/var/lib/ocis/config`.

`environment.etc` won't help you, because the config folder is under `/var/lib`, not `/etc`.

Some options here:

1. We move `OCIS_CONFIG_DIR` to `/etc/ocis`
    * technically I guess this is already possible by overriding `OCIS_CONFIG_DIR` in my settings
    * this lets the admin (or the module) use `environment.etc` to populate extra config files.

2. We add something like `services.ocis.configFiles` (`type = types.listOf types.path;`) that copies them for you.
    * How would the module copy them? It would be some sort of nasty symlink or runtime `install ...` script. Not a fan of this option


What if we need to specify a config file that contains secrets? OCIS currently
doesn't let us specify the actual path of `proxy.yaml` only the `OCIS_CONFIG_DIR`.

I use sops-nix and they have a [path](https://github.com/Mic92/sops-nix?tab=readme-ov-file#symlinks-to-other-directories) feature that lets you symlink a secret file into a known location. That would work.

🤔
