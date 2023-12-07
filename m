From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Thu, 07 Dec 2023 17:00:26 +0000
Message-ID: <271067.c1845714645@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1845714645
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When switching to a generation with this PR, from one that didn't have it, there's this error during activation:
```
stopping the following units: systemd-tmpfiles-setup.service
Failed to stop systemd-tmpfiles-setup.service: Operation refused, unit systemd-tmpfiles-setup.service may be requested by dependency only (it is configured to refuse manual start/stop).
See system logs and 'systemctl status systemd-tmpfiles-setup.service' for details.
```
and the service is not actually restarted.

This is probably due to the original service setting `RefuseManualStop = yes` but `switch-to-configuration.pl` only looks at the new service config (which has `RefuseManualStop = no`) to decide whether it will stop a service or not.

It's probably not a huge issue in the end, but maybe we should at least mention this in the release notes?
