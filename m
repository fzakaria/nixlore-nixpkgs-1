From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.uptime-kuma.settings.DATA_DIR is not defined as default value
Date: Wed, 18 Jun 2025 20:07:48 +0000
Message-ID: <324105.c2985552281@nixpkgs.nixlore.dev>
In-Reply-To: <324105@nixpkgs.nixlore.dev>
References: <324105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324105#issuecomment-2985552281
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like this should be updated or mentioned in the `services.uptime-kuma.settings`

Agreed :)

For anyone facing this issue, I believe something like
```nix
fileSystems."/var/lib/private/uptime-kuma" = {
  device = YOUR_PATH_HERE;
  fsType = "none";
  options = [ "bind" ];
};
```
would also work (and is perhaps more idiomatic ?)
Am pretty new to NixOS, so not too sure ^^

See : [Filesystems — NixOS Wiki](https://wiki.nixos.org/wiki/Filesystems)
