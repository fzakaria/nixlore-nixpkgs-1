From: "RealDaroche" <RealDaroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zeronsd: acl permissions, missing mask
Date: Wed, 20 Aug 2025 19:10:09 +0000
Message-ID: <402359.c3207708745@nixpkgs.nixlore.dev>
In-Reply-To: <402359@nixpkgs.nixlore.dev>
References: <402359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402359#issuecomment-3207708745
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really worth messing with ACLs ?

I've been doing the following, perhaps it should be default behavior ?

```nix
  systemd.services."zeronsd-${zerotierNetworkId}".serviceConfig = {
    StateDirectory = "zerotier-one";
  };
```
