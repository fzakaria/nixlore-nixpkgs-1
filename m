From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: consider optionally initializing repo on activation rather than archive creation
Date: Sat, 13 Dec 2025 12:52:43 +0000
Message-ID: <356386.c3649384835@nixpkgs.nixlore.dev>
In-Reply-To: <356386@nixpkgs.nixlore.dev>
References: <356386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356386#issuecomment-3649384835
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this surprising behavior. I agree that default should be running this service on activation.

Here was my workaround:

```nix
    # Ensure repository directories are created on activation (not just boot)
    # The upstream borgbackup module creates services but only runs them on boot
    # We trigger them during activation so deploys work without rebooting
    system.activationScripts.borgbackup-ensure-repos = lib.stringAfter [ "users" ] ''
      ${lib.concatStringsSep "\n" (
        lib.mapAttrsToList (name: repoCfg: ''
          ${config.systemd.package}/bin/systemctl start borgbackup-repo-${name}.service || true
        '') config.services.borgbackup.repos
      )}
    '';
```
