From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Fri, 07 Feb 2025 16:18:08 +0000
Message-ID: <362210.c2643381258@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2643381258
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I've noticed an issue if `privateUsers` is used in combination with `privateNetwork`. It seems the container then tries to `mknod /dev/net/tun`, which only works if `enableTun` is also set. [systemd/systemd#34243](https://github.com/systemd/systemd/issues/34243) seems related and their issue also was that they didnt allow the device. systemd's template unit file just always allows access to `/dev/net/tun`.

@0x5a4, I've been using `privateUsers` and  `privateNetwork` (on `24.11`) without `enableTun` and did not see any error message related to `/dev/net/tun`. Could you share the error and where you saw it, and if possible a minimal container config to reproduce the issue?
