From: "benhiemer" <benhiemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-gateway: remove assertion making system and user args truly optional
Date: Sat, 17 Aug 2024 22:53:29 +0000
Message-ID: <328645.c2295018833@nixpkgs.nixlore.dev>
In-Reply-To: <328645@nixpkgs.nixlore.dev>
References: <328645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328645#issuecomment-2295018833
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain the difference between having both --system and --user vs "all accessible entries are served"? Is it just that --merge with neither --system nor --user is the only way to get remote journals? 

Unfortunately, I do not know all differences but made the observation that `--merge` neither works with  `--system` nor `--user` in my use case. I can show you an example using this [nixos test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/systemd-journal-upload.nix#L98) which runs via `nix-build -A nixosTests.systemd-journal-upload`

Replace the line
`f"journalctl --file /var/log/journal/remote/remote-*.journal --identifier={identifier} | grep -F '{message}'"`

with this and the test still works (because `merge` gives you all remote log messages, too)
`f"journalctl --merge --identifier={identifier} | grep -F '{message}'"`

But replace it with this and the test fails (because `merge` and `system/user` does not work together in this case):
`f"journalctl --merge --system --user --identifier={identifier} | grep -F '{message}'"`

Using `system` and/or `user` seems to limit the `merge` parameter in some way. But I do not know if that means that `merge` and `user/system` are always mutually exclusive or not. Maybe in other environments or combined with further parameters, using both at the same time makes sense again.

I know the test uses journalctl and not systemd-journal-gateway, but the `merge` parameter works similar for both services (according to the documents and my observations).

> If so, doesn't that mean the assertion should rather be that at least one of --system, --user, and/or --merge needs to be used? Rather than one of --system or --user, and rather than (as you have it here) not caring?

Adding `merge` to the assertions would solve my use case, yes. But honestly, I would suggest using this PR and remove the assertions completely. Why should the nix-module making these assertions at all? If systemd-journal-gateway does not limit its given parameters, why would the nix-module do it? Do you know what the nix-module is trying to archive here?
