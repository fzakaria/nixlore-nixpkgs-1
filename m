From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Thu, 19 Jun 2025 19:16:30 +0000
Message-ID: <418136.r2943861844@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#pullrequestreview-2943861844
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Personally, I use these keys when I want to have systemd units that connect over SSH as a client to some other system. I could well believe there are other use cases, too.

You mean when running as superuser? Otherwise it doesn't make a lot of sense since normal users would probably just use a dedicated SSH keypair for that.

> A usecase I once had was to use agenix (which relies on host SSH keys) on machines that didn't have SSH running.

Okay, that indeed looks like a valid use case where one would not necessarily also want to enable the OpenSSH server and where they're accessed via superuser.

Given that, I'm no longer opposed to that in principle and since you also added dedicated test cases, it's fine from my point of view. Thanks for the PR.

> That said, it's niche usecase and perhaps not worth complicating services.openssh. Could this usecase be served with another module security.hostKeys.ssh.enable (or some such)?

In this case we'd have either duplicated code for OpenSSH and that dedicated service or the OpenSSH module would use that service, which essentially would boil down to this very PR.

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
