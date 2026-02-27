From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Fri, 27 Feb 2026 22:06:12 +0000
Message-ID: <272610.c3975356014@nixpkgs.nixlore.dev>
In-Reply-To: <272610@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#issuecomment-3975356014
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came to the conclusion the best here is to use systemd cgroups to manage backups.

Create a backup [slice](https://search.nixos.org/options?channel=25.11&query=systemd.slice&show=systemd.slices):

```nix
{
  systemd.slices.backup.sliceConfig = {
    CPUQuota=50%
    IOWeight=200
    MemoryMax=2G

    CPUAccounting=yes
    IOAccounting=yes
    CPUShares=512
    IOShares=256
    Nice=10
  };
}
```

Note the values are just examples, I didn't show tuned values.

Add the restic jobs to the slice:

```nix
{
  systemd.services.restic-job.serviceConfig.Slice = "backup.slice";
}
```

You can list slices with `systemd-cgls` and check resource usage with `systemd-cgtop`.

This way is more composable, applicable on any service and does not require to modify modules.
