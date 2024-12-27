From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: use systemd credentials for privateKeyFile and presharedKeyFile
Date: Fri, 27 Dec 2024 19:40:44 +0000
Message-ID: <364078.c2563980212@nixpkgs.nixlore.dev>
In-Reply-To: <364078@nixpkgs.nixlore.dev>
References: <364078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364078#issuecomment-2563980212
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test this properly currently but from a quick look at the code paths that could've printed the error you posted

> /etc/systemd/network/40-wg2.netdev:13: Failed to read credential for wireguard key (PresharedKey=), ignoring assignment: No such file or directory

I would assume the `No such file or directory` refers to reading the already loaded credential from `/run/credentials/systemd-networkd.service`. Can you check in there?
