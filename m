From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbox: don't force use of sudo in netbox-manage
Date: Mon, 23 Jun 2025 16:33:12 +0000
Message-ID: <419237.r2950744707@nixpkgs.nixlore.dev>
In-Reply-To: <419237@nixpkgs.nixlore.dev>
References: <419237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419237#pullrequestreview-2950744707
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good point, I hadn't thought about sudo-less systems. Could you replace it with `runuser` instead?
With your changes, if the user runs something like `netbox-manage collectstatic` as root, I think the script will happily replace static files, but with `root` as owner, which might cause some issues.

`runuser` should be fine because it has to be run as root, and works without having to be a setuid.
