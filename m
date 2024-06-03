From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.authorizedKeysInHomedir breaks gitea SSH authentication
Date: Mon, 03 Jun 2024 19:27:34 +0000
Message-ID: <316851.c2145959061@nixpkgs.nixlore.dev>
In-Reply-To: <316851@nixpkgs.nixlore.dev>
References: <316851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316851#issuecomment-2145959061
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AuthorizedKeysCommand makes things more fragile and can result in situations where you cannot fix certain gitea problems remotely because gitea broke SSH

It would be very bad if sshd would break down because a single authorizedkeyscommanduser command fails.
Just for completeness sake, I just tested it out by stopping the nspawn container with my git server and I could still open new SSH sessions on the host server.

> Right, in addition to the security problem

Are you actually using pam_ssh_agent_auth?

The default for it was fixed btw and it was not about the sshd default.

Anyways, I think the settings are fine and if you disagree, there were multiple alternatives described (another one is btw to use the internal ssh server of gitea) in this thread. It's up to you which to choose.

Closing.
