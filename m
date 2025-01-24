From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Fri, 24 Jan 2025 05:04:18 +0000
Message-ID: <373931.c2611607131@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2611607131
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try simply dropping the `systemd-udevd.service` dependency from `network-setup.service`? I don't think it's needed and it's likely the source of your problem.

Good catch, just tried and rechecked - it seems working, though the `(hasAttr dev cfg.greTunnels) ||` line still needs to be in the patch. The dependency graph looks better now, because it all depends on sysinit, which depends on udevd.

Should I squash my changes?
