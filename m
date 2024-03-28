From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 12:52:38 +0000
Message-ID: <296679.c2025114368@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2025114368
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After having to go through the service docs and actually getting the bloody thing to start up has me unsure on `ocis-init.service`. We want users to be configuring their ADMIN_PASSWORD declaratively and put it in their config using something like sops-nix/agenix. Running an imperative operation that creates a config, which can easily get lost/moved/deleted in sea of other files (e.g. impermanence) is undesired, especially for a service that is intended to not lose users' files, that'd be ironic :)

Running the `ocis init` command (which is what the `ocis-init.service` does) is required *regardless* of if we provide an option to set the admin password. It generates a bunch of stuff in `/var/lib/ocis/config` (and other subdirs) needed for the system to start properly (see the getting started docs: https://owncloud.dev/ocis/getting-started/).

We don't have to run this command, but then user intervention is required before they have a working ocis instance. If we don't run the command, then they would have to run it themselves. 

There's plenty of examples in `nixos/modules/*` of similiar type services (just grep for "-init.service" or "init-.*.service"), so I think this is a well established convention.

I do understand your point about imperatively creating a config, but:

1. All the options that the user can specify with `cfg.settings` override whatever `ocis init` creates in the config file.. so one can still declaratively manage the config with nixos (win!)
2. Re sea-of-files/impermanence this is a good point, but the config is created inside the state dir, which has to be persisted anyways (other wise all the files go poof on the next reboot). *And* the created config is in the state dir, so there's no extra runtime path that you have to backup or worry about (like if it wrote something in `/etc`)
3. I think it is a much nicer user experience (and also in-line with other nixos modules) that with a config as simple as 

    ```
    services.ocis = {
        enable = true;
        settings = {
          OCIS_INSECURE = "true";
        };
    };

    ``` 

    ... you get a working ocis instance.
4. Nearly everything about nixos modules is hiding imperative actions and instead presenting a nice beautiful declarative interface, so IMO this is doing exactly that.

As for the `cfg.adminPasswordFile` option itself: that option precisely allows the user to use sops/agenix, etc to declaratively specify their admin password (in fact i use sops-nix in my local testing).
