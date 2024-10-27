From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Sun, 27 Oct 2024 18:11:10 +0000
Message-ID: <351151.c2440122776@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2440122776
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this for [preservation](https://github.com/willibutz/preservation) and think that a good approach would be to create `/etc/machine-id` when it does not exist and populate it with `uninitialized\n` as  @arianvp suggests.
To properly have the commit service work with the machine-id persisted under a non-standard prefix the service needs to be slightly adapted, otherwise it will fail - either silently or with an error. depending on the exact setup.

for preservation, I came up with this. I'll try to push that soon together with some other changes:
```nix
boot.initrd.systemd.tmpfiles.settings.preservation."/sysroot/state/etc/machine-id".f = {
  user = "root";
  group = "root";
  mode = ":0644";
  argument = "uninitialized\\n";
};

systemd.services.systemd-machine-id-commit = {
  unitConfig.ConditionPathIsMountPoint = [
    ""
    "/state/etc/machine-id"
  ];
  serviceConfig.ExecStart = [
    ""
    "systemd-machine-id-setup --commit --root /state"
  ];
};
```
