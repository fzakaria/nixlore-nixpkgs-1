From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic: allow running under different users
Date: Wed, 20 Dec 2023 09:06:59 +0000
Message-ID: <275323.c1864106603@nixpkgs.nixlore.dev>
In-Reply-To: <275323@nixpkgs.nixlore.dev>
References: <275323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275323#issuecomment-1864106603
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, there is duplication between the different configuration options.

Since the current options can be seen as a subset of `services.borgmatic.jobs.<name>` they could be implemented by by having an automatic "default" job when they are used (they could also be deprecated and removed).

If you think that this is not a good idea then I am fine with writing a custom systemd service for my use case but having something like `services.borgmatic.jobs.<name>` would make it easier for other users encountering the same problem.
