From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 22:17:59 +0000
Message-ID: <383225.c3215823709@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3215823709
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took out the `stateVersion` stuff because I can't find a way to reproduce what @FabianRig described:

> For me, this does not work. With the changes, the DNS server does not start anymore. I've been trying to find a fix but couldn't put too much time in it.

Here's how I tested it:

- `git checkout 0da3c44a9460a26d2025ec3ed2ec60a895eb1114` (latest 24.05)
- `sudo nixos-container create technitium --nixos-path nixos --config-file test.nix`
- `sudo nixos-container start technitium`
- `sudo nixos-container root-login technitium`
- verify the service is running correctly and exit
- verify the web UI is working on technitium:5380
- `git checkout 816b50bf937a889dbf4e46b5ee2f9468efabd846` (original commit on this PR)
- `sudo nixos-container update technitium --nixos-path nixos --config-file test.nix`
- `sudo nixos-container root-login technitium`
- verify the service is running correctly and exit
- verify the web UI is working on technitium:5380

test.nix is

```
{ pkgs, ... }:
{
  services.technitium-dns-server = {
    enable = true;
    openFirewall = true;
  };
}
```

I thought this was how I reproduced it before, but I could be misremembering.
