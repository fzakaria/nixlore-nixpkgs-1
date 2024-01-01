From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question about kanata systemd service (how to reference a file in $HOME)
Date: Mon, 01 Jan 2024 22:58:37 +0000
Message-ID: <278135.c1873514976@nixpkgs.nixlore.dev>
In-Reply-To: <278135@nixpkgs.nixlore.dev>
References: <278135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278135#issuecomment-1873514976
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is indeed time-consuming to run `nixos-rebuild` repeatedly to get a stable and usable config.

My workaround for this is to view `nixos-rebuild` as a deployment tool instead of a development/testing tool, i.e., I only add a stable config to my NixOS config and using `nixos-rebuild` to deploy it.

For kanata, one way to get a stable config without `nixos-rebuild` is to run it directly, such as `sudo /path/to/kanata --cfg /path/to/your-config`.  Since kanata's NixOS module defines it as a systemd service, your approach of opening a hole from those hardening options is also viable.  To open a smallest hole, the following snippet is enough.

```nix
systemd.services.kanata-foo.serviceConfig = {
  ProtectHome = lib.mkForce "tmpfs";
  BindReadOnlyPaths = "/home/me/test-config.kanata";
};
```

Whether this hole is a security issue to you depends on your threat model.  In general, it is fine to expose a read-only file to a service.
