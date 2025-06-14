From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 14 Jun 2025 11:02:15 +0000
Message-ID: <379731.c2972614589@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2972614589
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have removed the extraInit stuff
> 
> Stupid question: Do you think it appropriate for me to re-add the `extraInit` to the budgie module, the mate module and the cinnamon module, which are not systemd managed and this PR does not work without it from my testing?

That is the furthest I can think of a stupid question, this is actually something I did not think about (considering it's so dependent on distro to distro).

It would be appropriate, the main issue is that this would add it to the global `/etc/profile` while `gcr-ssh-agent` is a user service.. It would work though.
