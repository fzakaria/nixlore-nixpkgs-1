From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Fri, 13 Sep 2024 15:41:28 +0000
Message-ID: <341596.c2349250357@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2349250357
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was shared with me by a community member as an alternative for those who *just want latest*. It likely has its problems at times, but we could add it to the wiki with a note about such.

```nix
  # THIS MIGHT EAT YOUR DATA. DO NOT USE WITH IMPORTANT ZPOOLS.
  nixpkgs.overlays = [
    (self: super: {
      zfs = super.zfs.overrideAttrs ({ meta ? { }, ... }: {
        meta = meta // { broken = false; };
      });

      linuxPackages_latest = super.linuxPackages_latest.extend (self: super: {
        zfs = super.zfs.overrideAttrs ({ meta ? { }, ... }: {
          meta = meta // { broken = false; };
        });
      });
    })
  ];
```
