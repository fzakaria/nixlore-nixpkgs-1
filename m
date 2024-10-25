From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 25 Oct 2024 16:44:15 +0000
Message-ID: <336988.c2438301312@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2438301312
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The /run/resolvconf/metrics directory has root as group, and also isn't group- or other-writeable, and dhcpcd doesn't run as root.

The source of the incorrect permissions was the network-setup script invoking `resolvconf` as root. I have found a simple solution using POSIX ACLs, see #351225.
