From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth 24.004.60 segmentation fault
Date: Sun, 20 Oct 2024 13:12:27 +0000
Message-ID: <309259.c2424954992@nixpkgs.nixlore.dev>
In-Reply-To: <309259@nixpkgs.nixlore.dev>
References: <309259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309259#issuecomment-2424954992
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This usually happens when the password prompt times out and the kernel crashes because it has no kernel. Do you have such timeout configured?

Actually, yes!

By default, on NixOS; the timeout for entering an LUKS password is set to `infinity`,
However, when using LVM with LUKS, AFAIK this is not done automatically.

You have to set the timeout back to `infinity` to avoid, for example your `plymouth` from crashing. You can do this with:
```
boot.initrd.systemd = {
  enable = true;

  units."dev-mapper-vg\\x2droot.device".text = ''
    [Unit]
    JobTimeoutSec=infinity
  '';
};
```
^ Remember to replace the volume name with the correct one.
