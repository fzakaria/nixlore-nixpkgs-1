From: "cody4k" <cody4k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DRBD sbin/drbdadm: No such file or directory
Date: Mon, 27 Nov 2023 19:21:27 +0000
Message-ID: <268172.c1828469509@nixpkgs.nixlore.dev>
In-Reply-To: <268172@nixpkgs.nixlore.dev>
References: <268172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268172#issuecomment-1828469509
X-GitHub-Login: cody4k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to my configuration.nix fixes this issue:
`systemd.services.drbd.serviceConfig = lib.mkForce {`
`  ExecStart = "${pkgs.drbd}/bin/drbdadm up all";`
`  ExecStop = "${pkgs.drbd}/bin/drbdadm down all";`
`};`

All this does is replace "sbin" with "bin" in the systemd unit file.
