From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: server wants to write to /var/lib/kanidm/kanidm.db.klock which is mounted read-only
Date: Fri, 10 Jan 2025 00:04:59 +0000
Message-ID: <312012.c2581478131@nixpkgs.nixlore.dev>
In-Reply-To: <312012@nixpkgs.nixlore.dev>
References: <312012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312012#issuecomment-2581478131
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround for now:
```nix
{
  lib,
  ...
}: {
  systemd.services."kanidm" = {
    serviceConfig = {
      # move /var/lib/kanidm from RO to RW
      BindReadOnlyPaths = lib.mkForce [
        "/nix/store"
        "/run/systemd/notify"
        "-/etc/resolv.conf"
        "-/etc/nsswitch.conf"
        "-/etc/hosts"
        "-/etc/localtime"
      ];
      BindPaths = [
        "/var/lib/kanidm"
      ];
    };
  };
}
```
