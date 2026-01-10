From: "DArtagan" <DArtagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid service not working out of the box
Date: Sat, 10 Jan 2026 00:28:28 +0000
Message-ID: <370689.c3731131872@nixpkgs.nixlore.dev>
In-Reply-To: <370689@nixpkgs.nixlore.dev>
References: <370689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370689#issuecomment-3731131872
X-GitHub-Login: DArtagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For fellow travelers: the work-around I settled on was to add the remote host's server key (`/etc/ssh/ssh_host_ed25519_key.pub`) to the local openssh service:
```
    openssh = {
      enable = true;
      knownHosts = {
        "truenas".publicKey = "ssh-ed25519 AAAA.....xyz";
      };
    };
    syncoid = {
      enable = true;
      commonArgs = [
        "--no-sync-snap"
        "--no-privilege-elevation"
      ];
      sshKey = config.sops.secrets."users/syncoid/ssh_private_key".path;
      commands = {
        truenas = {
          recursive = true;
          source = "backup-user@truenas:rpool/storage";
          target = "rpool/foreign-backups/truenas/storage";
        };
      };
    };
```
