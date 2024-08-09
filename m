From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic: allow running under different users
Date: Fri, 09 Aug 2024 06:05:58 +0000
Message-ID: <275323.c2277213058@nixpkgs.nixlore.dev>
In-Reply-To: <275323@nixpkgs.nixlore.dev>
References: <275323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275323#issuecomment-2277213058
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For one service, we have three-way to write the config, two the official way, one the Nix way.

Note that the third way with the various `--config` profiles is also suggested "officially" in a sense:

> If you need even more customizability, you can specify alternate configuration paths on the command-line with borgmatic's --config flag. (See borgmatic --help for more information.) For instance, if you want to schedule your various borgmatic backups to run at different times, you'll need multiple entries in your [scheduling software of choice](https://torsion.org/borgmatic/docs/how-to/set-up-backups/#autopilot), each entry using borgmatic's --config flag instead of relying on /etc/borgmatic.d.

(https://torsion.org/borgmatic/docs/how-to/make-per-application-backups/)

----

For what it's worth, for the sake of just a single configuration, customizing the user isn't particularly cumbersome at all IMHO.

Since the borgmatic service is triggered using a systemd timer, so you can use the plumbing that NixOS already provides for creating drop-in overrides for the corresponding unit files to tweak certain things not exposed by the NixOS module:
```
{
  services.borgmatic = {
    enable = true;
    ...
  };
  
  systemd.services.borgmatic = {
    serviceConfig = {
      User = "myuser";
      Group = "mygroup";
    };
  };

  systemd.timers.borgmatic = {
    timerConfig = {
      OnCalendar = "Fri *-*-* 18:00:00";
      WakeSystem = "true";
    };
  };
}
```
All that is really needed to extend this to work with multiple profiles would be the ability to generate multiple `.service` and `.timer` files. What if each `services.borgmatic.configurations.<name>` had an optional attribute `profile`, which caused the corresponding config to be written to e.g. `/etc/borgmatic-<profile>.d/<name>.yaml`, and then the systemd unit files could be "templatized" to take the profile name as an argument (e.g. `borgmatic@nextcloud.service`)?

This would avoid introducing a duplicate hierarchy of options, instead just reusing the existing `services.borgmatic.settings` and `services.borgmatic.configurations.<name>` ones. Drop-in overrides like above then let you create overrides per-profile (`systemd.services."borgmatic@nextcloud"`) _and_ globally (`systemd.services."borgmatic@"`), essentially for free.
