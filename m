From: "MunsMan" <MunsMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.glance: "Server Stats" module is broken
Date: Thu, 03 Apr 2025 19:47:10 +0000
Message-ID: <391310.c2776769363@nixpkgs.nixlore.dev>
In-Reply-To: <391310@nixpkgs.nixlore.dev>
References: <391310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391310#issuecomment-2776769363
X-GitHub-Login: MunsMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might have found a solution.

```nix
systemd.services.glance = {
  serviceConfig = {
    ProcSubset = lib.mkForce "subset";
    ReadOnlyPaths = [
        "/proc/filesystems"
        "/proc/stat"
        "/proc/cpuinfo"
    ];
  };
};
```

Sadly, I haven't found much documentation about `ProcSubset`.
