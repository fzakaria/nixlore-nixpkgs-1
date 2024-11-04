From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Set /var/lib/acme permissions to 755
Date: Mon, 04 Nov 2024 15:47:56 +0000
Message-ID: <353659.c2455064514@nixpkgs.nixlore.dev>
In-Reply-To: <353659@nixpkgs.nixlore.dev>
References: <353659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353659#issuecomment-2455064514
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The setting of [StateDirectoryMode here](https://github.com/NixOS/nixpkgs/blob/a86d06940e17a4c236d9ea3cefdd323cad362679/nixos/modules/security/acme/default.nix#L156) should have been doing this already. I'm not sure how it is getting into that state, perhaps it's[ these tmpfiles rules?](https://github.com/NixOS/nixpkgs/blob/a86d06940e17a4c236d9ea3cefdd323cad362679/nixos/modules/security/acme/default.nix#L979)

[`StateDirectoryMode=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectoryMode=) sets permissions for [`StateDirectory`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=) which is indeed nested by default in `/var/lib` and includes `/var/lib/acme` in our case. It means that systemd ensures permissions for this directory at runtime when the relevant service is started.

> How were you able to validate that this fixes the permissions? I would assume homeMode is a one time operation when the directory is created.

I didn't check when or if the scripted home directory creation changes permissions for already existing directories. With `systemd-sysusers`, home directories are managed by `systemd-tmpfiles` which applies these settings during each NixOS configuration activation.

These together mean that if I activate a configuration that doesn't involve restarting acme services, permissions on `/var/lib/acme` are reset to `700`, and nginx doesn't have access to it anymore.

I've checked this by running `nixos-rebuild switch` on the system where I have acme configured with nginx. Before this change, I had nginx complaining along the lines of `SSL: error:8000000D:system library::Permission denied:calling fopen(/var/lib/acme/.../fullchain.pem, r` and `Reload failed for Nginx Web Server.` on each switch.
