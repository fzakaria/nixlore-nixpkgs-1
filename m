From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Sun, 13 Oct 2024 14:04:47 +0000
Message-ID: <336988.c2408993150@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2408993150
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it with `nixosTests.networking.scripted.dhcpSimple`. The first error seems to be a race condition: it looks like systemd is trying to set up the sandbox while `resolvconf.service` hasn't run yet. I'm not sure about the second error, however /etc/resolv.conf file seems to be populated correctly.
