From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] polaris: 0.14.3 -> 0.15.0
Date: Wed, 26 Feb 2025 12:33:22 +0000
Message-ID: <379645.c2684831307@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645#issuecomment-2684831307
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I checked out this branch and rebuilt my system. Polaris won't start, `systemctl status polaris` gives me

```
× polaris.service - Polaris Music Server
     Loaded: loaded (/etc/systemd/system/polaris.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2025-02-26 09:54:15 CET; 3h 29min ago
   Duration: 57ms
 Invocation: 784e40cf69e749e6bdd225d8b52936f3
    Process: 285807 ExecStart=/nix/store/0asrgynd75nb480ydl0h7jnml48gjsn6-polaris-0.15.0/bin/polaris --foreground --port 5050 --database /var/lib/polaris/db.sqlite >
   Main PID: 285807 (code=exited, status=238/STATE_DIRECTORY)
```

My polaris config looks like this:

```nix
{
  services.polaris = {
    enable = true;
    port = 5050;
    settings = {
      album_art_pattern = "(cover|front|folder)\.(jpeg|jpg|png|bmp|gif)";
      mount_dirs = [
        {
          source = "/var/lib/polaris-music";
          name = "common";
        }
      ];
      users = [{
        name = "jakob";
        admin = true;
        initial_password = "bla";
      }];
    };
  };

  services.nginx.virtualHosts.${hostname} = {
    locations."/" = {
      proxyPass = "http://127.0.0.1:${toString config.services.polaris.port}/";
      proxyWebsockets = true;
    };
  };

  users.groups.polaris = {};
  users.users.polaris = {
    isNormalUser = false;
    isSystemUser = true;
    group = "polaris";
    home = "/var/lib/polaris";
    createHome = true;
  }
}
```

`journalctl -u polaris` gives me:

```
systemd[1]: Started Polaris Music Server.
(polaris)[285807]: polaris.service: Failed to set up special execution directory in /var/lib: File exists
(polaris)[285807]: polaris.service: Failed at step STATE_DIRECTORY spawning /nix/store/0asrgynd75nb480ydl0h7jnml48gjsn6-polaris-0.15.0/bin>
systemd[1]: polaris.service: Main process exited, code=exited, status=238/STATE_DIRECTORY
systemd[1]: polaris.service: Failed with result 'exit-code'.
systemd[1]: polaris.service: Scheduled restart job, restart counter is at 5.
systemd[1]: polaris.service: Start request repeated too quickly.
systemd[1]: polaris.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Polaris Music Server.
```

Does it start on your machine with `DynamicUser = true;` in the systemd unit? What's the difference with your setup?
