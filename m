From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Sun, 27 Oct 2024 16:13:14 +0000
Message-ID: <351151.c2440083015@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2440083015
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added these lines to my config for hosts where I have `/etc/machine-id` as a bind mount to persistent storage:

```nix
      boot.initrd.systemd.suppressedUnits = [ "systemd-machine-id-commit.service" ];
      systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];
```

I'm not sure if both are necessary.
