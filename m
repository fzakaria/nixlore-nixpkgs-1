From: "gocza" <gocza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ddclient: race condition (in systemd?)
Date: Sun, 08 Nov 2026 20:23:13 +0000
Message-ID: <350408.c6726645431@nixpkgs.nixlore.dev>
In-Reply-To: <350408@nixpkgs.nixlore.dev>
References: <350408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350408#issuecomment-6726645431
X-GitHub-Login: gocza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue that likely is the proper fix though? Since the service has [`DynamicUser`](https://www.mankier.com/5/systemd.exec#User/Group_Identity-DynamicUser), the ddclient user isn't an 'real' user but only exists in systemd (see the linked man page). When its NSS resolver isn't loaded yet, it will seem like the user doesn't exist, even when the service looks up its own name.
