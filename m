From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-frr-exporter: fix communication to frr unix socket
Date: Wed, 01 Jan 2025 16:07:13 +0000
Message-ID: <369539.c2567063406@nixpkgs.nixlore.dev>
In-Reply-To: <369539@nixpkgs.nixlore.dev>
References: <369539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369539#issuecomment-2567063406
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to accessing the unix socket address family, it is necessary to either add the `frr-exporter` user to the socket files (e.g. `/var/run/frr/bgpd.vty`) using a posix acl, or to run the exporter with the `frr` user / `frrvty` group.
